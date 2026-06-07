import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_drawer_util.dart';

class FaceTypeResultsScreen extends StatelessWidget {
  final Map<String, String> answers;
  final VoidCallback onReset;

  const FaceTypeResultsScreen({
    super.key,
    required this.answers,
    required this.onReset,
  });

  String _getMakeupRecommendation() {
    final faceShape = answers['face_shape'] ?? '';
    final eyeType = answers['eye_type'] ?? '';
    final skinColor = answers['skin_tone'] ?? 'Medium';
    final makeupPref = answers['makeup_preference'] ?? '';

    String recommendation = '';

    // Face shape recommendations
    switch (faceShape) {
      case 'Round':
        recommendation +=
            '🔵 Round Face:\n• Use contouring to add definition\n• Apply blush on cheekbones, not apples\n• Use matte bronzer to define jawline\n';
        break;
      case 'Square':
        recommendation +=
            '⬜ Square Face:\n• Soften angles with rounded contouring\n• Use cream blush for softness\n• Highlight center of forehead and chin\n';
        break;
      case 'Oval':
        recommendation +=
            '⭕ Oval Face:\n• Lucky you! Most makeup works well\n• Balanced blush placement\n• Highlight and contour freely\n';
        break;
      case 'Heart':
        recommendation +=
            '❤️ Heart Face:\n• Apply blush closer to ear\n• Contour jawline to create width\n• Balance forehead with bronzer\n';
        break;
      case 'Oblong':
        recommendation +=
            '📏 Oblong Face:\n• Apply blush horizontally\n• Use bronzer on temples\n• Avoid vertical contouring lines\n';
        break;
      case 'Diamond':
        recommendation +=
            '💎 Diamond Face:\n• Contour cheekbones subtly\n• Widen forehead with highlight\n• Soften chin with blush\n';
        break;
    }

    // Eye type recommendations
    recommendation += '\n👁️ Eye Type: $eyeType\n';
    switch (eyeType) {
      case 'Almond':
        recommendation += '• Emphasize shape with eyeliner\n• Use eyeshadow to widen naturally\n';
        break;
      case 'Round':
        recommendation +=
            '• Use eyeliner to create definition\n• Apply lighter shade on lid\n• Avoid heavy shadow under eye\n';
        break;
      case 'Hooded':
        recommendation +=
            '• Focus shadow above crease\n• Use lighter shades on lid\n• Create illusion of bigger eye\n';
        break;
      case 'Deep-set':
        recommendation +=
            '• Use highlighter on lid\n• Avoid dark shadows\n• Emphasize lash line\n';
        break;
      case 'Monolid':
        recommendation +=
            '• Extend eyeliner beyond eye\n• Use eyeshadow to create dimension\n• Play with colors\n';
        break;
      case 'Upturned':
        recommendation +=
            '• Emphasize upward lift naturally\n• Use tightline eyeliner\n• Apply blush to lift cheeks\n';
        break;
    }

    // Undertone and skin tone recommendations
    recommendation += '\n🎨 Color Recommendations:\n';
    final undertone = answers['undertone'] ?? '';

    if (undertone == 'Warm') {
      recommendation +=
          '• Warm: Gold, bronze, terracotta, warm reds\n• Avoid cool pinks and silvers\n';
    } else if (undertone == 'Cool') {
      recommendation +=
          '• Cool: Silver, rose, cool pinks, blues\n• Avoid warm golds and oranges\n';
    } else if (undertone == 'Neutral') {
      recommendation +=
          '• Neutral: Both warm and cool tones work!\n• Mix and match as you prefer\n';
    }

    if (skinColor == 'Fair' || skinColor == 'Light') {
      recommendation +=
          '• Light skin: Bold colors pop, try jewel tones\n';
    } else if (skinColor == 'Medium' || skinColor == 'Olive') {
      recommendation +=
          '• Medium skin: Rich, warm and cool colors work\n';
    } else if (skinColor == 'Deep' || skinColor == 'Dark') {
      recommendation +=
          '• Deep skin: Bold, vibrant colors are stunning\n';
    }

    // Makeup preference
    if (makeupPref == 'Minimal makeup') {
      recommendation +=
          '\n✨ Minimal Look:\n• Focus on skincare\n• Light tint, mascara, lip balm\n• Natural glow products\n';
    } else if (makeupPref == 'Natural enhanced') {
      recommendation +=
          '\n✨ Natural Enhanced:\n• BB cream or light foundation\n• Subtle contour and blush\n• One statement product\n';
    } else if (makeupPref == 'Moderate makeup') {
      recommendation +=
          '\n✨ Moderate Makeup:\n• Full coverage base\n• Blended contouring\n• Multiple eyeshadow shades\n• Defined lips\n';
    } else if (makeupPref == 'Bold makeup') {
      recommendation +=
          '\n✨ Bold Look:\n• Dramatic eyeshadow\n• Bold lip colors\n• Strong brows\n• Glitter or sparkle\n';
    }

    return recommendation;
  }

  @override
  Widget build(BuildContext context) {
    final recommendation = _getMakeupRecommendation();

    return Scaffold(
      backgroundColor: AppTheme.background,
      drawer: AppDrawerUtil.buildAppDrawer(context),
      appBar: AppDrawerUtil.buildAppBarWithMenu(context, 'Your Face Type Profile'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.primary, AppTheme.primaryLight],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Your Makeup Profile',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Personalized recommendations based on your analysis',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Quick Profile Summary
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.primary, width: 2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProfileItem('Face Shape', answers['face_shape'] ?? 'N/A'),
                  const SizedBox(height: 12),
                  _buildProfileItem('Eye Type', answers['eye_type'] ?? 'N/A'),
                  const SizedBox(height: 12),
                  _buildProfileItem('Lip Type', answers['lip_type'] ?? 'N/A'),
                  const SizedBox(height: 12),
                  _buildProfileItem('Eyebrow Type', answers['eyebrow_type'] ?? 'N/A'),
                  const SizedBox(height: 12),
                  _buildProfileItem('Cheekbone Type', answers['cheekbone_type'] ?? 'N/A'),
                  const SizedBox(height: 12),
                  _buildProfileItem('Skin Tone', answers['skin_tone'] ?? 'N/A'),
                  const SizedBox(height: 12),
                  _buildProfileItem('Undertone', answers['undertone'] ?? 'N/A'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Recommendations
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primary.withValues(alpha: 0.1),
                    blurRadius: 8,
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '💄 Makeup Recommendations',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    recommendation,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: AppTheme.textDark,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Tips
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.primaryLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        '💡 Pro Tips',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '• Practice makes perfect - try different techniques\n• Invest in good quality brushes\n• Take photos in natural lighting\n• Don\'t be afraid to experiment\n• Your features are unique and beautiful',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Action Buttons
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onReset,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Retake Quiz',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: BorderSide(color: AppTheme.primary, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Back to Home',
                  style: TextStyle(
                    color: AppTheme.primary,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppTheme.textGrey,
            fontSize: 14,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppTheme.primaryLight,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: AppTheme.primary,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }
}
