import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'makeup_detail_screen.dart';

class SuggestionsScreen extends StatelessWidget {
  final String occasion;
  const SuggestionsScreen({super.key, required this.occasion});

  final List<Map<String, String>> _suggestions = const [
    {'name': 'Natural Glow', 'desc': 'Light foundation, nude lips'},
    {'name': 'Rosy Blush', 'desc': 'Pink tones, dewy finish'},
    {'name': 'Bold Brows', 'desc': 'Defined brows, minimal rest'},
    {'name': 'Smoky Eye', 'desc': 'Dark eyes, nude lips'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text('$occasion Looks'),
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _suggestions.length,
        itemBuilder: (_, index) {
          final item = _suggestions[index];
          return GestureDetector(
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => MakeupDetailScreen(name: item['name']!))),
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                      color: Colors.pink.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4))
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryLight,
                      borderRadius: const BorderRadius.horizontal(
                          left: Radius.circular(12)),
                    ),
                    child: Icon(Icons.face_retouching_natural,
                        color: AppTheme.primary, size: 36),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item['name']!,
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text(item['desc']!,
                            style: TextStyle(color: AppTheme.textGrey)),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Icon(Icons.arrow_forward_ios, size: 16),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}