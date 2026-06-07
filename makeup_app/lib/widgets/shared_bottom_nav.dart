import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SharedBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const SharedBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      currentIndex: currentIndex,
      selectedItemColor: AppTheme.primary,
      unselectedItemColor: AppTheme.textGrey,
      onTap: (index) {
        if (index == 0) {
          // Navigate to Home
          Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
        } else if (index == 1) {
          // Navigate to Favorites
          Navigator.pushNamedAndRemoveUntil(context, '/favorites', (route) => false);
        } else if (index == 2) {
          // Navigate to Settings
          Navigator.pushNamedAndRemoveUntil(context, '/settings', (route) => false);
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite),
          label: 'Favorites',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings),
          label: 'Settings',
        ),
      ],
    );
  }
}
