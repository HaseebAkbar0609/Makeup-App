import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../config/app_config.dart';
import '../utils/app_logger.dart';

/// AdMob monetization (rubric item 11).
///
/// Uses Google's official TEST ad unit IDs (see [AppConfig]). Swap in real IDs
/// + your real AdMob App ID (AndroidManifest meta-data) before publishing.
class AdService {
  AdService._();
  static final AdService instance = AdService._();

  static const String _tag = 'Ads';

  bool _initialized = false;
  Future<void>? _initFuture;
  InterstitialAd? _interstitialAd;
  bool _isLoadingInterstitial = false;

  bool get isSupported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  bool get isInitialized => _initialized;

  /// Ensures the Mobile Ads SDK is ready before loading banner/interstitial ads.
  Future<void> ensureInitialized() async {
    if (_initialized || !isSupported) return;
    _initFuture ??= _initInternal();
    await _initFuture;
  }

  Future<void> init() => ensureInitialized();

  Future<void> _initInternal() async {
    if (_initialized || !isSupported) return;
    try {
      await MobileAds.instance.initialize();
      _initialized = true;
      AppLogger.i('Mobile Ads SDK initialised', tag: _tag);
      loadInterstitial();
    } catch (e, s) {
      AppLogger.e('Ad init failed', tag: _tag, error: e, stackTrace: s);
      rethrow;
    }
  }

  String get bannerAdUnitId => AppConfig.admobBannerAdUnitId;

  /// Pre-loads an interstitial so it can be shown instantly later.
  void loadInterstitial() {
    if (!isSupported || _isLoadingInterstitial || _interstitialAd != null) {
      return;
    }
    _isLoadingInterstitial = true;
    InterstitialAd.load(
      adUnitId: AppConfig.admobInterstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isLoadingInterstitial = false;
          AppLogger.i('Interstitial loaded', tag: _tag);
        },
        onAdFailedToLoad: (error) {
          _interstitialAd = null;
          _isLoadingInterstitial = false;
          AppLogger.w('Interstitial failed to load: $error', tag: _tag);
        },
      ),
    );
  }

  /// Shows the pre-loaded interstitial (if available) and loads the next one.
  /// No-op (but harmless) when ads are unsupported or not yet loaded.
  void showInterstitial() {
    if (!isSupported) return;
    final ad = _interstitialAd;
    if (ad == null) {
      AppLogger.d('Interstitial not ready; pre-loading for next time',
          tag: _tag);
      loadInterstitial();
      return;
    }
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _interstitialAd = null;
        loadInterstitial();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _interstitialAd = null;
        AppLogger.w('Interstitial show failed: $error', tag: _tag);
        loadInterstitial();
      },
    );
    ad.show();
    _interstitialAd = null;
  }
}
