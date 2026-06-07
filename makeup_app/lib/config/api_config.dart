import 'package:flutter/foundation.dart';

/// Backend API configuration.
///
/// The base URL is resolved per-platform so the app "just works" in each
/// environment, and can always be overridden with
/// `--dart-define=API_BASE_URL=https://your-host`.
///
///   * Android emulator   -> http://10.0.2.2:3000  (host loopback)
///   * Web / desktop      -> http://localhost:3000
///   * Physical device    -> pass API_BASE_URL=http://YOUR_LAN_IP:3000
///   * Production (Render)-> pass API_BASE_URL=https://YOUR_APP.onrender.com
class ApiConfig {
  ApiConfig._();

  static const String _override =
      String.fromEnvironment('API_BASE_URL', defaultValue: '');

  static String get baseUrl {
    if (_override.isNotEmpty) return _override;
    if (kIsWeb) return 'http://localhost:3000';
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:3000';
    }
    return 'http://localhost:3000';
  }

  static String get apiUrl => '$baseUrl/api';
}
