import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'ads_config.dart';

class AdsManager {
  static InterstitialAd? _interstitialAd;
  static bool _isInterstitialLoading = false;

  static RewardedAd? _rewardedAd;
  static bool _isRewardedLoading = false;

  static int _interstitialCounter = 0;
  static const int interstitialShowEvery = 2;

  static Future<void> initAndPreload() async {
    await MobileAds.instance.initialize();
    preloadInterstitial();
    preloadRewarded();
  }

  static BannerAd createBannerAd({
    required BannerAdListener listener,
  }) {
    final ad = BannerAd(
      adUnitId: AdsConfig.bannerId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: listener,
    );

    ad.load();
    return ad;
  }

  static void preloadInterstitial() {
    if (_isInterstitialLoading || _interstitialAd != null) return;

    _isInterstitialLoading = true;

    InterstitialAd.load(
      adUnitId: AdsConfig.interstitialId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _isInterstitialLoading = false;
          _interstitialAd = ad;
        },
        onAdFailedToLoad: (error) {
          _isInterstitialLoading = false;
          _interstitialAd = null;
        },
      ),
    );
  }

  static bool showInterstitialWithCounter({VoidCallback? onClosed}) {
    _interstitialCounter++;

    if (_interstitialCounter % interstitialShowEvery != 0) {
      return false;
    }

    final ad = _interstitialAd;
    if (ad == null) {
      preloadInterstitial();
      return false;
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _interstitialAd = null;
        preloadInterstitial();
        onClosed?.call();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _interstitialAd = null;
        preloadInterstitial();
        onClosed?.call();
      },
    );

    ad.show();
    _interstitialAd = null;
    return true;
  }

  static void preloadRewarded() {
    if (_isRewardedLoading || _rewardedAd != null) return;

    _isRewardedLoading = true;

    RewardedAd.load(
      adUnitId: AdsConfig.rewardedId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _isRewardedLoading = false;
          _rewardedAd = ad;
        },
        onAdFailedToLoad: (error) {
          _isRewardedLoading = false;
          _rewardedAd = null;
        },
      ),
    );
  }

  static bool showRewarded({
    required VoidCallback onReward,
    VoidCallback? onClosed,
  }) {
    final ad = _rewardedAd;
    if (ad == null) {
      preloadRewarded();
      return false;
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _rewardedAd = null;
        preloadRewarded();
        onClosed?.call();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _rewardedAd = null;
        preloadRewarded();
        onClosed?.call();
      },
    );

    ad.show(
      onUserEarnedReward: (ad, reward) {
        onReward();
      },
    );

    _rewardedAd = null;
    return true;
  }
}