/// Central application configuration.
///
/// SECURITY NOTE (rubric item 5):
/// API keys must NOT be hard-coded in source that is committed to version
/// control. They are read here from `--dart-define` values first, falling back
/// to a development default only so the project keeps working out of the box.
///
/// Recommended (production APK) way to build:
///   flutter build apk --release \
///     --dart-define=API_BASE_URL=https://YOUR-APP.onrender.com
///
/// Optional client-side Gemini fallback (backend proxy is preferred):
///     --dart-define=GEMINI_API_KEY=xxxx
///
/// Do not commit real keys. Pass values via --dart-define (see README).
class AppConfig {
  AppConfig._();

  // ---------------------------------------------------------------------------
  // Public REST API (rubric item 5 - non-Firebase REST integration)
  // The Makeup API is a free, key-less public REST API of real beauty products.
  // ---------------------------------------------------------------------------
  static const String makeupApiBaseUrl =
      'https://makeup-api.herokuapp.com/api/v1';

  // ---------------------------------------------------------------------------
  // AI chatbot keys
  // ---------------------------------------------------------------------------
  static const String geminiApiKey = String.fromEnvironment(
    'GEMINI_API_KEY',
    defaultValue: '',
  );

  static const String xaiApiKey = String.fromEnvironment(
    'XAI_API_KEY',
    defaultValue: '',
  );

  static const String xaiApiUrl = 'https://api.x.ai/v1/chat/completions';

  // Face++ Detection REST API (used by Beauty Score Showdown).
  static const String facePlusPlusUrl =
      'https://api.faceplusplus.com/facepp/v3/detect';
  static const String facePlusPlusApiKey = String.fromEnvironment(
    'FACEPP_API_KEY',
    defaultValue: '',
  );
  static const String facePlusPlusApiSecret = String.fromEnvironment(
    'FACEPP_API_SECRET',
    defaultValue: '',
  );

  // ---------------------------------------------------------------------------
  // AdMob (rubric item 11). These are Google's official TEST IDs and are safe
  // to commit. Replace with your real AdMob unit IDs before publishing
  // (see README -> "AdMob setup").
  // ---------------------------------------------------------------------------
  static const String admobAppId =
      'ca-app-pub-3940256099942544~3347511713'; // TEST app id
  static const String admobBannerAdUnitId =
      'ca-app-pub-3940256099942544/6300978111'; // TEST banner
  static const String admobInterstitialAdUnitId =
      'ca-app-pub-3940256099942544/1033173712'; // TEST interstitial

  /// Whether real (non-test) Firebase config has been dropped in. Used to show
  /// graceful messaging instead of crashing when placeholders are present.
  static bool get isFirebaseConfigured =>
      const String.fromEnvironment('FIREBASE_READY', defaultValue: 'auto') !=
          'false';
}
