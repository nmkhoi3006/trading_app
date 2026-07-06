import 'package:shared_preferences/shared_preferences.dart';

class RememberMeService {
  RememberMeService._();

  static const _rememberMeKey = 'rememberMe';

  static Future<bool> isRememberMeEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_rememberMeKey) ?? false;
  }

  static Future<void> saveRememberMe(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_rememberMeKey, value);
  }
}
