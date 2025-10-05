import 'package:flutter_intership_practice_task2/screens/login/login_screen.dart';
import 'package:get/get.dart';

class SplashController extends GetxController{

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    Future.delayed(Duration(seconds: 3),()=>Get.toNamed("/login"),);

  }
}