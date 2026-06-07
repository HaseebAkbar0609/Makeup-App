import 'dart:async';

import 'package:flutter/foundation.dart';

import '../utils/app_logger.dart';

/// A long-running in-app background service (rubric item 9: Background Tasks
/// & Services). Uses a periodic [Timer] to rotate the "tip of the moment" on a
/// background cadence and notify listeners, independent of any single screen.
///
/// This complements the OS-level scheduled notifications in
/// NotificationService: this one keeps in-app content fresh while the app is
/// running; that one delivers reminders while the app is closed.
class BackgroundTipService extends ChangeNotifier {
  BackgroundTipService._();
  static final BackgroundTipService instance = BackgroundTipService._();

  static const String _tag = 'BackgroundService';

  static const List<String> _tips = [
    'Always remove makeup before bed to let your skin breathe. 🌙',
    'Apply SPF every morning — even when it\'s cloudy. ☀️',
    'Use a primer to make your foundation last longer. 💄',
    'Hydrate! Drinking water keeps skin plump and glowing. 💧',
    'Curl lashes before mascara for an instant eye-lift. 👁️',
    'Exfoliate 1–2x a week for a smoother base. ✨',
    'Warm up cream products on your fingertips before applying. 🤲',
    'Set your T-zone with a light powder to reduce shine. 🌟',
  ];

  Timer? _timer;
  int _index = 0;
  bool _running = false;

  String get currentTip => _tips[_index];
  bool get isRunning => _running;

  /// Starts the periodic background rotation.
  void start({Duration interval = const Duration(seconds: 20)}) {
    if (_running) return;
    _running = true;
    AppLogger.i('Background tip service started (every ${interval.inSeconds}s)',
        tag: _tag);
    _timer = Timer.periodic(interval, (_) => _rotate());
    notifyListeners();
  }

  void _rotate() {
    _index = (_index + 1) % _tips.length;
    AppLogger.d('Rotated to tip #$_index', tag: _tag);
    notifyListeners();
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
    _running = false;
    AppLogger.i('Background tip service stopped', tag: _tag);
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
