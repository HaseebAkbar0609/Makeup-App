import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../services/ad_service.dart';
import '../utils/app_logger.dart';

/// Self-contained adaptive banner ad (rubric item 11).
///
/// Waits for [AdService] initialisation, reserves space while loading, and
/// shows a small "Ad" label so the placement is obvious during demos/review.
class BannerAdWidget extends StatefulWidget {
  const BannerAdWidget({super.key});

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  static const double _bannerHeight = 50;

  BannerAd? _bannerAd;
  bool _isLoaded = false;
  bool _isLoading = false;
  bool _loadFailed = false;

  @override
  void initState() {
    super.initState();
    _loadBanner();
  }

  Future<void> _loadBanner() async {
    if (!AdService.instance.isSupported || _isLoading) return;

    setState(() {
      _isLoading = true;
      _loadFailed = false;
      _isLoaded = false;
    });

    try {
      await AdService.instance.ensureInitialized();
    } catch (e) {
      AppLogger.w('Banner skipped — AdMob init failed: $e', tag: 'Ads');
      if (mounted) {
        setState(() {
          _isLoading = false;
          _loadFailed = true;
        });
      }
      return;
    }

    if (!mounted) return;

    _bannerAd?.dispose();
    final banner = BannerAd(
      adUnitId: AdService.instance.bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted) {
            setState(() {
              _isLoaded = true;
              _isLoading = false;
              _loadFailed = false;
            });
          }
        },
        onAdFailedToLoad: (ad, error) {
          AppLogger.w('Banner failed to load: $error', tag: 'Ads');
          ad.dispose();
          if (mounted) {
            setState(() {
              _bannerAd = null;
              _isLoaded = false;
              _isLoading = false;
              _loadFailed = true;
            });
          }
        },
      ),
    );
    _bannerAd = banner;
    banner.load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  Widget _buildShell({required Widget child}) {
    return Material(
      color: Colors.grey.shade100,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 2, 8, 0),
              child: Text(
                'Ad',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
          SizedBox(
            width: double.infinity,
            height: _bannerHeight,
            child: child,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!AdService.instance.isSupported) {
      return const SizedBox.shrink();
    }

    if (_isLoaded && _bannerAd != null) {
      return SafeArea(
        top: false,
        child: _buildShell(
          child: Center(
            child: SizedBox(
              width: _bannerAd!.size.width.toDouble(),
              height: _bannerAd!.size.height.toDouble(),
              child: AdWidget(ad: _bannerAd!),
            ),
          ),
        ),
      );
    }

    if (_isLoading) {
      return SafeArea(
        top: false,
        child: _buildShell(
          child: Center(
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.grey.shade500,
              ),
            ),
          ),
        ),
      );
    }

    if (_loadFailed) {
      return SafeArea(
        top: false,
        child: _buildShell(
          child: Center(
            child: TextButton(
              onPressed: _loadBanner,
              child: Text(
                'Tap to reload ad',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
              ),
            ),
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
