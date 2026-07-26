import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefService {
  static const String loginKey = 'isLoggedIn';

  // Save login status
  Future<void> saveLogin(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(loginKey, value);
  }

  // Get login status
  Future<bool> getLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(loginKey) ?? false;
  }

  // Clear login status
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(loginKey);
  }
}