import 'package:flutter_intership_practice_task2/services/localization_service.dart';
import 'package:get/get.dart';

class ChangeLanguageController extends GetxController{
  RxString selectedLanguage = 'English'.obs;
/*changeLanguage start here*/
void changeLanguage(String lang){
  selectedLanguage.value = lang;
  Get.updateLocale(LocalizationService.getLocaleFromLanguage(lang));
}
/*changeLanguage end here*/
}