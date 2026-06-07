import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesProvider extends ChangeNotifier {
  static const String _favoritesKey = 'favorite_looks';
  final List<String> _favoriteIds = [];
  late SharedPreferences _prefs;
  bool _isInitialized = false;

  bool get isInitialized => _isInitialized;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _favoriteIds.clear();
    final saved = _prefs.getStringList(_favoritesKey) ?? [];
    _favoriteIds.addAll(saved);
    _isInitialized = true;
    notifyListeners();
  }

  List<String> getFavoriteLooksList() {
    return List.from(_favoriteIds);
  }

  bool isFavorite(String lookId) {
    return _favoriteIds.contains(lookId);
  }

  void toggleFavorite(String lookId) {
    if (_favoriteIds.contains(lookId)) {
      _favoriteIds.remove(lookId);
    } else {
      _favoriteIds.add(lookId);
    }
    notifyListeners();
    _saveFavorites();
  }

  void addFavorite(String lookId) {
    if (!_favoriteIds.contains(lookId)) {
      _favoriteIds.add(lookId);
      notifyListeners();
      _saveFavorites();
    }
  }

  void removeFavorite(String lookId) {
    if (_favoriteIds.contains(lookId)) {
      _favoriteIds.remove(lookId);
      notifyListeners();
      _saveFavorites();
    }
  }

  Future<void> _saveFavorites() async {
    await _prefs.setStringList(_favoritesKey, _favoriteIds);
  }
}
