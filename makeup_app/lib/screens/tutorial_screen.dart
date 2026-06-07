import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'favorites_screen.dart';

class TutorialScreen extends StatelessWidget {
  final String lookName;
  const TutorialScreen({super.key, required this.lookName});

  final List<Map<String, String>> _steps = const [
    {'step': '1', 'title': 'Prep Your Skin', 'desc': 'Cleanse and moisturize your face. Apply primer for longer-lasting makeup.'},
    {'step': '2', 'title': 'Apply Foundation', 'desc': 'Use a brush or sponge to blend foundation evenly across your face.'},
    {'step': '3', 'title': 'Conceal', 'desc': 'Apply concealer under eyes and on any blemishes, blend well.'},
    {'step': '4', 'title': 'Add Blush', 'desc': 'Smile and apply blush to the apples of your cheeks, blending upward.'},
    {'step': '5', 'title': 'Eye Makeup', 'desc': 'Apply eyeshadow, eyeliner, and mascara as per the look.'},
    {'step': '6', 'title': 'Lips', 'desc': 'Apply lip liner, then fill in with your chosen lipstick shade.'},
    {'step': '7', 'title': 'Set the Look', 'desc': 'Use setting spray or powder to lock in your makeup all day.'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text('$lookName Tutorial'),
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _steps.length,
              itemBuilder: (_, index) {
                final step = _steps[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundColor: AppTheme.primary,
                        child: Text(step['step']!,
                            style: const TextStyle(color: Colors.white)),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(step['title']!,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text(step['desc']!,
                                style:
                                    TextStyle(color: AppTheme.textGrey)),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const FavoritesScreen())),
                child: const Text('Save to Favorites ♡'),
              ),
            ),
          )
        ],
      ),
    );
  }
}