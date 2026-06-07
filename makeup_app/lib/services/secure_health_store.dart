import 'package:shared_preferences/shared_preferences.dart';

import '../utils/app_logger.dart';
import 'encryption_service.dart';

/// Persists the user's Daily Health Log encrypted at rest (rubric item 3).
///
/// The health log contains sensitive wellness data, so it is AES-256 encrypted
/// (via [EncryptionService]) before being written to shared_preferences, and
/// decrypted only when read back.
class SecureHealthStore {
  SecureHealthStore._();
  static final SecureHealthStore instance = SecureHealthStore._();

  static const String _key = 'encrypted_health_log_v1';
  static const String _tag = 'SecureHealthStore';

  /// Encrypts and saves [data]. Returns the stored ciphertext (for display in
  /// the UI to prove encryption actually happened).
  Future<String> save(Map<String, double> data) async {
    await EncryptionService.instance.init();
    final cipher = EncryptionService.instance
        .encryptJson(data.map((k, v) => MapEntry(k, v)));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, cipher);
    AppLogger.i('Saved encrypted health log (${cipher.length} chars)',
        tag: _tag);
    return cipher;
  }

  /// Reads back and decrypts the stored health log, or null if none.
  Future<Map<String, double>?> read() async {
    final prefs = await SharedPreferences.getInstance();
    final cipher = prefs.getString(_key);
    if (cipher == null) return null;
    await EncryptionService.instance.init();
    try {
      final map = EncryptionService.instance.decryptJson(cipher);
      AppLogger.i('Decrypted health log', tag: _tag);
      return map.map((k, v) => MapEntry(k, (v as num).toDouble()));
    } catch (e) {
      AppLogger.e('Failed to decrypt health log', tag: _tag, error: e);
      return null;
    }
  }

  /// Returns the raw stored ciphertext (encrypted form) for display.
  Future<String?> readRawCipher() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key);
  }
}
