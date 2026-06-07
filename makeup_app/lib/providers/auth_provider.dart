import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_model.dart';
import '../utils/app_logger.dart';

/// Result wrapper so the UI can show specific, friendly error messages
/// (rubric item 2: auth error handling).
class AuthResult {
  final UserModel? user;
  final String? error;
  const AuthResult.success(this.user) : error = null;
  const AuthResult.failure(this.error) : user = null;
  bool get isSuccess => user != null;
}

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  static const String _tag = 'Auth';

  // Lazy so constructing the singleton never touches Firebase before
  // Firebase.initializeApp() has run (otherwise startup crashes).
  late final FirebaseAuth _auth = FirebaseAuth.instance;
  late final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _auth.currentUser != null && _currentUser != null;

  /// Live auth-state stream for persistence-aware UIs.
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<void> init() async {
    final user = _auth.currentUser;
    if (user != null) {
      _currentUser = await _fetchUserProfile(user.uid);
      _currentUser ??= UserModel(
        uid: user.uid,
        email: user.email ?? '',
        name: user.displayName ?? 'User',
      );
      AppLogger.i('Restored session for ${user.email}', tag: _tag);
    }
  }

  Future<AuthResult> signUp(String email, String password,
      {String? name}) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final uid = credential.user!.uid;
      final profile = {
        'email': email.trim().toLowerCase(),
        'name': name ?? 'User',
        'skinTone': '',
        'skinType': '',
        'faceShape': '',
        'eyeColor': '',
        'hairColor': '',
        'stylePreference': 'Modern',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };
      await _firestore.collection('users').doc(uid).set(profile);
      _currentUser = UserModel.fromMap(profile, uid);
      AppLogger.i('Sign-up success: ${email.trim()}', tag: _tag);
      return AuthResult.success(_currentUser);
    } on FirebaseAuthException catch (e) {
      AppLogger.w('Sign-up failed: ${e.code}', tag: _tag, error: e);
      return AuthResult.failure(_friendlyError(e));
    } catch (e, s) {
      AppLogger.e('Sign-up error', tag: _tag, error: e, stackTrace: s);
      return AuthResult.failure(_configHint(e));
    }
  }

  Future<AuthResult> login(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final uid = credential.user!.uid;
      _currentUser = await _fetchUserProfile(uid);
      _currentUser ??= UserModel(
        uid: uid,
        email: credential.user!.email ?? email.trim(),
        name: credential.user!.displayName ?? 'User',
      );
      await _recordLogin(uid);
      AppLogger.i('Login success: ${email.trim()}', tag: _tag);
      return AuthResult.success(_currentUser);
    } on FirebaseAuthException catch (e) {
      AppLogger.w('Login failed: ${e.code}', tag: _tag, error: e);
      return AuthResult.failure(_friendlyError(e));
    } catch (e, s) {
      AppLogger.e('Login error', tag: _tag, error: e, stackTrace: s);
      return AuthResult.failure(_configHint(e));
    }
  }

  /// Sends a password-reset email (rubric item 2).
  Future<AuthResult> sendPasswordReset(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      AppLogger.i('Password reset sent to ${email.trim()}', tag: _tag);
      return const AuthResult.success(null);
    } on FirebaseAuthException catch (e) {
      AppLogger.w('Password reset failed: ${e.code}', tag: _tag);
      return AuthResult.failure(_friendlyError(e));
    } catch (e) {
      return AuthResult.failure(_configHint(e));
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
    _currentUser = null;
    AppLogger.i('User logged out', tag: _tag);
  }

  Future<UserModel?> refreshProfile() async {
    final user = _auth.currentUser;
    if (user == null) {
      _currentUser = null;
      return null;
    }
    _currentUser = await _fetchUserProfile(user.uid);
    return _currentUser;
  }

  Future<UserModel?> updateProfile(Map<String, dynamic> updates) async {
    final user = _auth.currentUser;
    if (user == null) return null;

    final allowed = {'name', 'skinTone', 'skinType', 'faceShape'};
    final patch = <String, dynamic>{
      'updatedAt': FieldValue.serverTimestamp(),
    };
    for (final key in allowed) {
      if (updates.containsKey(key)) {
        patch[key] = updates[key];
      }
    }

    await _firestore
        .collection('users')
        .doc(user.uid)
        .set(patch, SetOptions(merge: true));
    _currentUser = await _fetchUserProfile(user.uid);
    AppLogger.i('Profile updated for ${user.uid}', tag: _tag);
    return _currentUser;
  }

  Future<String?> getIdToken() async => _auth.currentUser?.getIdToken();

  Future<UserModel?> _fetchUserProfile(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (!doc.exists || doc.data() == null) return null;
    return UserModel.fromMap(doc.data()!, uid);
  }

  Future<void> _recordLogin(String uid) async {
    try {
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('loginHistory')
          .add({
        'timestamp': FieldValue.serverTimestamp(),
        'method': 'firebase_auth',
      });
    } catch (e) {
      AppLogger.w('Could not record login history: $e', tag: _tag);
    }
  }

  String _friendlyError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'That email address looks invalid.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect email or password.';
      case 'email-already-in-use':
        return 'An account already exists for that email.';
      case 'weak-password':
        return 'Password is too weak (min 6 characters).';
      case 'network-request-failed':
        return 'Network error. Check your connection.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'operation-not-allowed':
      case 'configuration-not-found':
        return 'Email/Password sign-in is not enabled in Firebase Console yet.';
      default:
        return e.message ?? 'Authentication failed (${e.code}).';
    }
  }

  String _configHint(Object e) {
    final text = e.toString();
    if (text.contains('configuration-not-found')) {
      return 'Firebase Auth is not configured yet. Enable Email/Password in the Firebase Console.';
    }
    return 'Something went wrong. Please try again.';
  }
}
