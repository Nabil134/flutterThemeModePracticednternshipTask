import 'dart:convert';
import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:get/get.dart';

class LocalizationService extends Translations{
  static final locale = const Locale('en','US');
  static final fallbackLocale = const Locale('en', 'US');
  static final langs = ['English', 'Arabic', 'Turkish'];
  static final locales=[
    const Locale('en','US'),
    const Locale('ar','SA'),
    const Locale('tr','TR'),
  ];
  /*changeLocale start here*/
  static void changeLocale(String lang){
    final locale= getLocaleFromLanguage(lang);
    Get.updateLocale(locale);
  }
  /*changeLocale end here*/
  /*getLocaleFromLanguage start here*/
 static Locale getLocaleFromLanguage(String lang){
   for(int i=0;i<langs.length;i++){
     if(lang==lang[i]) return locales[i];
   }
return locale;
 }
  /*getLocaleFromLanguage end here*/
  /*loadTranslations start here*/
  static Future<void> loadTranslations() async {
_keys={
  'en_US': await _loadJson('assets/lang/en.json'),
  'ar_SA': await _loadJson('assets/lang/ar.json'),
  'tr_TR': await _loadJson('assets/lang/tr.json'),
};
  }
  /*loadTranslations end here*/
  /*_loadJson start here*/
  static Future<Map<String,String>> _loadJson(String path) async {
String data = await rootBundle.loadString(path);
Map<String,dynamic> jsonResult = json.decode(data);
return jsonResult.map((key, value) => MapEntry(key, value.toString(),),);
  }
  /*_loadJson end here*/
  @override
  Map<String, Map<String, String>> get keys => _keys;

  static Map<String, Map<String, String>> _keys = {};
}