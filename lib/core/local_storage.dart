import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static Future<void> saveAppData(String keyname, bool state) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(keyname, state);
  }

  static Future<bool> getAppData(String keyname) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyname) ?? false;
  }
}