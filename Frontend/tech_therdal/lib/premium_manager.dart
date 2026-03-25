import 'package:shared_preferences/shared_preferences.dart';

class PremiumManager {
  static const _keyPremium = 'isPremium';

  /// Save premium status
  static Future<void> setPremium(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyPremium, value);
  }

  /// Load premium status
  static Future<bool> getPremium() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyPremium) ?? false;
  }
}
