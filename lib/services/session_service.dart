import 'package:shared_preferences/shared_preferences.dart';

class SessionService {
  static const _loginKey = 'isLoggedIn';

  Future<bool> isLoggedIn() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getBool(_loginKey) ?? false;
  }

  Future<void> setLoggedIn(bool value) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(_loginKey, value);
  }

  Future<void> clear() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.clear();
  }
}
