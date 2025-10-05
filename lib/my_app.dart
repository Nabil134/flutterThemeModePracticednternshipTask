import 'package:flutter/material.dart';
import 'package:flutter_intership_practice_task2/controllers/change_theme_controller.dart';
import 'package:flutter_intership_practice_task2/screens/changeLanguage/change_language_screen.dart';
import 'package:flutter_intership_practice_task2/services/localization_service.dart';
import 'package:flutter_intership_practice_task2/utils/theme/theme.dart';
import 'package:get/get.dart';
import 'bindings/app_bindings.dart';
import 'controllers/change_language_controller.dart';
import 'screens/login/login_screen.dart';
import 'screens/splash/splash_screen.dart';

class MyApp extends StatelessWidget {
  ChangeThemeController changeThemeController = Get.put(ChangeThemeController());
  ChangeLanguageController changeLanguageController = Get.put(ChangeLanguageController(),);


  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      ()=> GetMaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        initialBinding: AppBindings(),
        translations:LocalizationService(),
        locale: LocalizationService.getLocaleFromLanguage(
            changeLanguageController.selectedLanguage.value),
        fallbackLocale: LocalizationService.fallbackLocale,
        getPages: [
          GetPage(name: "/", page: ()=>SplashScreen(),),
          GetPage(name: "/login", page: ()=>LoginScreen(),),
          GetPage(name: "/changelanguage", page: ()=>ChangeLanguageScreen(),),
        ],
        themeMode: changeThemeController.isDarkMode.value
            ? ThemeMode.dark
            : ThemeMode.light,
        theme: UAppTheme.lightTheme,
        darkTheme: UAppTheme.darkTheme,
      ),
    );
  }
}

