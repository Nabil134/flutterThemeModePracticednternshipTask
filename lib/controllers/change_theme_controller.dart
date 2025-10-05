import 'package:flutter/material.dart';
import 'package:flutter_intership_practice_task2/screens/local_storage.dart';
import 'package:get/get.dart';

class ChangeThemeController extends GetxController{
RxBool isDarkMode=false.obs;
@override
  void onInit() {
    super.onInit();
    //isDarkMode.value = Get.isDarkMode;
_loadTheme();//Load Save Theme
   // changeTheme(isDarkMode.value);
  }
  /*changeTheme start here*/
/*changeTheme start here*/
Future<void> changeTheme(bool dark) async {
  await LocalStorage.saveTheme(dark);
  isDarkMode.value = dark;
  Get.changeThemeMode(dark ? ThemeMode.dark : ThemeMode.light);
}
/*changeTheme end here*/


/*loadTheme start here*/
Future<void> _loadTheme() async {
 bool dark= await LocalStorage.loadTheme();
 isDarkMode.value=dark;
 Get.changeThemeMode(dark ? ThemeMode.dark : ThemeMode.light);
}
/*loadTheme end here*/

}