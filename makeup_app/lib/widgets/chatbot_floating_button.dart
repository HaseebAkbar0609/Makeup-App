import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../screens/gemini_chatbot_screen.dart';

class ChatbotFloatingButton extends StatelessWidget {
  final BuildContext context;

  const ChatbotFloatingButton({
    super.key,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const GeminiChatbotScreen(),
          ),
        );
      },
      icon: const Icon(Icons.chat_bubble),
      label: const Text('Chat with AI'),
      backgroundColor: AppTheme.primary,
      foregroundColor: Colors.white,
    );
  }
}
