import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/app_logger.dart';
import 'app_theme.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _kDarkModeKey = 'darkMode';
  bool _isDarkMode = false;

  ThemeProvider() {
    _loadThemePreference();
  }

  bool get isDarkMode => _isDarkMode;

  ThemeData get currentTheme =>
      _isDarkMode ? AppTheme.darkTheme : AppTheme.theme;

  Future<void> _loadThemePreference() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isDarkMode = prefs.getBool(_kDarkModeKey) ?? false;
      notifyListeners();
    } catch (e) {
      AppLogger.w('Error loading theme preference: $e', tag: 'Theme');
    }
  }

  Future<void> toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_kDarkModeKey, _isDarkMode);
    } catch (e) {
      AppLogger.w('Error saving theme preference: $e', tag: 'Theme');
    }
    notifyListeners();
  }

  Future<void> setDarkMode(bool isDark) async {
    _isDarkMode = isDark;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_kDarkModeKey, isDark);
    } catch (e) {
      AppLogger.w('Error saving theme preference: $e', tag: 'Theme');
    }
    notifyListeners();
  }
}
