import 'dart:io';

class AdsConfig {
  static String get bannerId {
    if (Platform.isAndroid) {
      // Android test banner
      return 'ca-app-pub-3940256099942544/6300978111';
    } else if (Platform.isIOS) {
      // Gerçek IOS Banner ID
      return 'ca-app-pub-4276458126571067/2864823368';
    }
    return '';
  }

  static String get interstitialId {
    if (Platform.isAndroid) {
      // Android test interstitial
      return 'ca-app-pub-3940256099942544/1033173712';
    } else if (Platform.isIOS) {
      // Gerçek IOS Interstitial ID
      return 'ca-app-pub-4276458126571067/5674147082';
    }
    return '';
  }

  static String get rewardedId {
    if (Platform.isAndroid) {
      // Android test rewarded
      return 'ca-app-pub-3940256099942544/5224354917';
    } else if (Platform.isIOS) {
      // Gerçek IOS Rewarded ID
      return 'ca-app-pub-4276458126571067/9281553321';
    }
    return '';
  }
}