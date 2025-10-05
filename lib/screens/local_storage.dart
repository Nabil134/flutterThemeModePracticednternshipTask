import 'package:shared_preferences/shared_preferences.dart';

import '../utils/constant/texts.dart';

class LocalStorage{
  /*load Theme*/
  static Future<bool> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(UText.themeKey) ?? false;
  }
  /*load Theme*/
/*save Theme*/
  static Future<void> saveTheme(bool isDark) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(UText.themeKey,isDark);
}
/*save Theme*/
}