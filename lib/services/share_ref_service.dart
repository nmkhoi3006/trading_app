import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefService {
  static const rememberKey = "remember_me";

  Future<void> saveRememberMe(bool value) async {
    final pref = await SharedPreferences.getInstance();

    await pref.setBool(rememberKey, value);
  }

  Future<bool> loadRememberMe() async {
    final pref = await SharedPreferences.getInstance();

    return pref.getBool(rememberKey) ?? false;
  }
}
