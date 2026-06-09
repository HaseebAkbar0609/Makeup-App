import 'package:flutter/foundation.dart';

/// Backend API configuration.
///
/// The base URL is resolved per-platform so the app works in each environment,
/// and can always be overridden with
/// `--dart-define=API_BASE_URL=https://your-host`.
///
///   * Android emulator (debug) -> http://10.0.2.2:3000  (host loopback)
///   * Web / desktop (debug)    -> http://localhost:3000
///   * Release APK / production -> [productionBackendUrl] (your Render HTTPS URL)
///   * Override anytime         -> --dart-define=API_BASE_URL=...
class ApiConfig {
  ApiConfig._();

  /// Public Render backend URL (safe to commit — not a secret).
  /// Replace `YOUR-GLAM-AI-BACKEND` with your actual Render service name, e.g.
  /// `https://glam-ai-backend.onrender.com`.
  static const String productionBackendUrl =
      'https://makeup-app-backend.onrender.com';

  static const String _override =
      String.fromEnvironment('API_BASE_URL', defaultValue: '');

  static String get baseUrl {
    if (_override.isNotEmpty) return _override;
    // Release builds (APK/IPA) must not default to emulator localhost.
    if (kReleaseMode) return productionBackendUrl;
    if (kIsWeb) return 'http://localhost:3000';
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:3000';
    }
    return 'http://localhost:3000';
  }

  static String get apiUrl => '$baseUrl/api';

  /// True when the baked-in production URL has not been customised yet.
  static bool get isPlaceholderProductionUrl =>
      productionBackendUrl.contains('YOUR-GLAM-AI-BACKEND');

  /// True when the app is pointing at a local/dev backend (not Render HTTPS).
  static bool get isLocalDevUrl {
    final url = baseUrl.toLowerCase();
    return url.contains('localhost') ||
        url.contains('127.0.0.1') ||
        url.contains('10.0.2.2') ||
        url.startsWith('http://192.168.') ||
        url.startsWith('http://10.');
  }
}
