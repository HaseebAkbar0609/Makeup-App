import 'dart:async';
import 'dart:convert';

import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../config/app_config.dart';
import '../utils/app_logger.dart';

/// Single source of truth for the in-app AI beauty assistant.
///
/// Strategy (in order):
///   1. Call the Node backend `POST /api/chat` (the Gemini key lives there, so
///      it is never shipped inside the client). Used when the backend is
///      reachable (localhost in dev, your Render URL in production).
///   2. If the backend is unreachable, fall back to calling Gemini directly
///      from the device using [AppConfig.geminiApiKey]. This keeps the
///      assistant working even before the backend is deployed.
///
/// Both paths use Google Gemini with a model fallback list so a single model
/// being overloaded (HTTP 503) or rate-limited (429) does not break chat.
class AiChatService {
  AiChatService._();

  static const String _tag = 'AiChat';

  static const String _systemPrompt =
      'You are Glam AI, a friendly professional beauty and makeup expert '
      'assistant. You help users with makeup techniques, skincare advice, '
      'product recommendations, and beauty trends. Keep responses concise '
      '(2-4 sentences) but informative and practical. Use a warm tone and the '
      'occasional tasteful emoji. Focus on beauty-related topics; politely '
      'redirect unrelated questions back to beauty.';

  /// Models tried in order for the direct-from-device fallback.
  static const List<String> _models = [
    'gemini-2.5-flash',
    'gemini-flash-latest',
    'gemini-2.0-flash',
  ];

  static final http.Client _client = http.Client();

  /// Sends [message] with prior [history] (list of `{role, content}` where
  /// role is `user` or `assistant`) and returns the assistant's reply text.
  ///
  /// Throws an [AiChatException] with a user-friendly message on failure.
  static Future<String> sendMessage(
    String message,
    List<Map<String, String>> history,
  ) async {
    final trimmed = message.trim();
    if (trimmed.isEmpty) {
      throw AiChatException('Please type a message first.');
    }

    // 1) Preferred path: backend proxy.
    Object? backendError;
    try {
      final reply = await _viaBackend(trimmed, history);
      if (reply.trim().isNotEmpty) return reply.trim();
    } on _NonRetryableAi catch (e) {
      // Backend reached but AI returned a hard error (e.g. blocked content).
      throw AiChatException(e.message);
    } catch (e) {
      backendError = e;
      AppLogger.w('Backend chat unavailable, using direct Gemini: $e',
          tag: _tag);
    }

    // 2) Fallback path: direct Gemini from the device.
    try {
      return await _viaGeminiDirect(trimmed, history);
    } on AiChatException {
      if (AppConfig.geminiApiKey.isEmpty) {
        throw AiChatException(_configurationError(backendError));
      }
      rethrow;
    }
  }

  static Future<String> _viaBackend(
    String message,
    List<Map<String, String>> history,
  ) async {
    final uri = Uri.parse('${ApiConfig.apiUrl}/chat');
    final res = await _client
        .post(
          uri,
          headers: const {'Content-Type': 'application/json'},
          body: jsonEncode({
            'message': message,
            'history': history,
          }),
        )
        .timeout(const Duration(seconds: 35));

    final data =
        res.body.isNotEmpty ? jsonDecode(res.body) as Map<String, dynamic> : {};

    if (res.statusCode == 200 && data['reply'] is String) {
      AppLogger.i('AI reply via backend', tag: _tag);
      return data['reply'] as String;
    }

    // 501 = server has no key configured; let the direct fallback try instead.
    if (res.statusCode == 501) {
      throw Exception('Backend has no AI key configured');
    }

    final msg = (data['error'] as String?) ?? 'AI request failed (${res.statusCode})';
    // 4xx (except rate limit) are not worth retrying via fallback either.
    if (res.statusCode >= 400 &&
        res.statusCode < 500 &&
        res.statusCode != 429) {
      throw _NonRetryableAi(msg);
    }
    throw Exception(msg);
  }

  static Future<String> _viaGeminiDirect(
    String message,
    List<Map<String, String>> history,
  ) async {
    final apiKey = AppConfig.geminiApiKey;
    if (apiKey.isEmpty) {
      throw AiChatException(
        'AI is not configured. Add a Gemini API key (backend .env GEMINI_API_KEY '
        'or --dart-define=GEMINI_API_KEY=...).',
      );
    }

    final contents = <Content>[];
    for (final turn in history) {
      final text = turn['content'];
      if (text == null || text.isEmpty) continue;
      if (turn['role'] == 'assistant' || turn['role'] == 'model') {
        contents.add(Content.model([TextPart(text)]));
      } else {
        contents.add(Content.text(text));
      }
    }
    contents.add(Content.text(message));

    Object? lastError;
    for (final modelName in _models) {
      try {
        final model = GenerativeModel(
          model: modelName,
          apiKey: apiKey,
          systemInstruction: Content.system(_systemPrompt),
          generationConfig: GenerationConfig(
            temperature: 0.7,
            maxOutputTokens: 1024,
          ),
        );
        final response = await model
            .generateContent(contents)
            .timeout(const Duration(seconds: 35));
        final text = response.text?.trim();
        if (text != null && text.isNotEmpty) {
          AppLogger.i('AI reply via direct Gemini ($modelName)', tag: _tag);
          return text;
        }
        lastError = 'Empty response from $modelName';
      } catch (e) {
        lastError = e;
        AppLogger.w('Gemini model $modelName failed: $e', tag: _tag);
        // Try the next model (handles 503/429/model-not-found transparently).
      }
    }

    AppLogger.e('All AI paths failed', tag: _tag, error: lastError);
    throw AiChatException(_friendlyError(lastError));
  }

  static String _configurationError(Object? backendError) {
    final backend = ApiConfig.baseUrl;
    final errText = backendError?.toString().toLowerCase() ?? '';

    if (ApiConfig.isPlaceholderProductionUrl && !ApiConfig.isLocalDevUrl) {
      return 'AI is not configured. Edit productionBackendUrl in '
          'lib/config/api_config.dart (replace YOUR-GLAM-AI-BACKEND with your '
          'Render service name), or rebuild with '
          '--dart-define=API_BASE_URL=https://YOUR-APP.onrender.com';
    }

    if (ApiConfig.isLocalDevUrl) {
      return 'Cannot reach the backend at $backend. On a physical Android device '
          'you must use your Render HTTPS URL, not localhost or 10.0.2.2. '
          'Rebuild the APK with '
          '--dart-define=API_BASE_URL=https://YOUR-APP.onrender.com '
          'and set GEMINI_API_KEY on Render (or pass --dart-define=GEMINI_API_KEY=...).';
    }

    if (errText.contains('backend has no ai key') ||
        errText.contains('501') ||
        errText.contains('gemini_api_key is not configured')) {
      return 'Backend at $backend is reachable but GEMINI_API_KEY is missing. '
          'Open your Render dashboard → Environment → add GEMINI_API_KEY, then '
          'redeploy the backend.';
    }

    if (errText.contains('socket') ||
        errText.contains('timeout') ||
        errText.contains('failed host') ||
        errText.contains('connection') ||
        errText.contains('network') ||
        errText.contains('clientexception')) {
      return 'Cannot reach the backend at $backend. Check that Render is running, '
          'the URL is correct, and your phone has internet. Rebuild with '
          '--dart-define=API_BASE_URL=https://YOUR-APP.onrender.com if needed.';
    }

    return 'AI is not configured. Set GEMINI_API_KEY on your Render backend '
        '(recommended) or rebuild with --dart-define=GEMINI_API_KEY=... . '
        'Current backend: $backend';
  }

  static String _friendlyError(Object? error) {
    final text = error?.toString().toLowerCase() ?? '';
    if (text.contains('api key') ||
        text.contains('api_key') ||
        text.contains('unauthor') ||
        text.contains('permission')) {
      return 'AI key issue: the Gemini API key is invalid or lacks access. '
          'Create a key at https://aistudio.google.com/app/apikey.';
    }
    if (text.contains('quota') || text.contains('rate') || text.contains('429')) {
      return 'The AI is rate-limited right now. Please wait a moment and try again.';
    }
    if (text.contains('socket') ||
        text.contains('timeout') ||
        text.contains('failed host') ||
        text.contains('network')) {
      return 'Network problem reaching the AI. Check your connection and retry.';
    }
    return 'Sorry, the AI could not respond right now. Please try again.';
  }
}

/// User-friendly AI failure carrying a displayable [message].
class AiChatException implements Exception {
  final String message;
  AiChatException(this.message);
  @override
  String toString() => message;
}

/// Internal marker for backend errors that should NOT trigger the direct
/// Gemini fallback (e.g. content blocked / bad request).
class _NonRetryableAi implements Exception {
  final String message;
  _NonRetryableAi(this.message);
}
