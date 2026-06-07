import 'ai_chat_service.dart';

/// Thin compatibility wrapper kept so existing screens keep working.
///
/// NOTE: The original xAI / Grok integration is intentionally retired because
/// the provided xAI account has no credits/licenses (the API returns HTTP 403
/// "your team doesn't have any credits"), so it can never return answers.
/// All chat now flows through [AiChatService] (backend proxy -> Google Gemini),
/// which is verified working. If you later fund an xAI account you can route
/// these calls to xAI again.
class XAIApiService {
  static Future<String> sendMessage(String userMessage) {
    return AiChatService.sendMessage(userMessage, const []);
  }

  static Future<String> sendMessageWithHistory(
    String userMessage,
    List<Map<String, String>> conversationHistory,
  ) {
    return AiChatService.sendMessage(userMessage, conversationHistory);
  }
}
