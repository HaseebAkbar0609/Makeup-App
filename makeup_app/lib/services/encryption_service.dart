import 'dart:convert';

import 'package:encrypt/encrypt.dart' as enc;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../utils/app_logger.dart';

/// Security service (rubric item 3: Encryption & Decryption).
///
/// WHAT IS ENCRYPTED:
///   * Sensitive at-rest data such as the user's Daily Health Log entries and
///     any locally cached sensitive profile fields.
///
/// HOW:
///   * Algorithm: AES-256 in CBC mode with PKCS7 padding (via the `encrypt`
///     package, backed by PointyCastle).
///   * A 256-bit symmetric key is generated once with a cryptographically
///     secure RNG and stored in the platform key-store via
///     `flutter_secure_storage` (Android Keystore / iOS Keychain). The key is
///     NEVER written to plain shared_preferences or committed to source.
///   * A fresh random 128-bit IV is generated for every encryption and is
///     prepended to the ciphertext as `base64(iv):base64(cipher)` so each
///     encryption is non-deterministic.
class EncryptionService {
  EncryptionService._internal();
  static final EncryptionService instance = EncryptionService._internal();

  static const String _keyStorageId = 'glam_ai_aes_key_v1';
  static const String _tag = 'Encryption';

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  enc.Encrypter? _encrypter;
  enc.Key? _key;
  bool _initialized = false;

  bool get isReady => _initialized && _encrypter != null;

  /// Loads the AES key from secure storage, generating & persisting a new one
  /// on first launch. Safe to call multiple times.
  Future<void> init() async {
    if (_initialized) return;
    try {
      String? base64Key = await _secureStorage.read(key: _keyStorageId);
      if (base64Key == null || base64Key.isEmpty) {
        final newKey = enc.Key.fromSecureRandom(32); // 256-bit
        base64Key = newKey.base64;
        await _secureStorage.write(key: _keyStorageId, value: base64Key);
        AppLogger.i('Generated new AES-256 key in secure storage', tag: _tag);
      } else {
        AppLogger.d('Loaded existing AES key from secure storage', tag: _tag);
      }
      _key = enc.Key.fromBase64(base64Key);
      _encrypter = enc.Encrypter(enc.AES(_key!, mode: enc.AESMode.cbc));
      _initialized = true;
    } catch (e, s) {
      AppLogger.e('Failed to initialise EncryptionService',
          tag: _tag, error: e, stackTrace: s);
      rethrow;
    }
  }

  /// Encrypts [plainText] and returns `base64(iv):base64(cipher)`.
  String encryptText(String plainText) {
    _assertReady();
    final iv = enc.IV.fromSecureRandom(16);
    final encrypted = _encrypter!.encrypt(plainText, iv: iv);
    return '${iv.base64}:${encrypted.base64}';
  }

  /// Reverses [encryptText]. Returns the original plaintext.
  String decryptText(String payload) {
    _assertReady();
    final parts = payload.split(':');
    if (parts.length != 2) {
      throw const FormatException('Malformed ciphertext (expected iv:cipher)');
    }
    final iv = enc.IV.fromBase64(parts[0]);
    final encrypted = enc.Encrypted.fromBase64(parts[1]);
    return _encrypter!.decrypt(encrypted, iv: iv);
  }

  /// Convenience: encrypt a JSON-serialisable map.
  String encryptJson(Map<String, dynamic> data) => encryptText(jsonEncode(data));

  /// Convenience: decrypt back into a map.
  Map<String, dynamic> decryptJson(String payload) =>
      jsonDecode(decryptText(payload)) as Map<String, dynamic>;

  void _assertReady() {
    if (!isReady) {
      throw StateError(
          'EncryptionService not initialised. Call init() during startup.');
    }
  }
}
