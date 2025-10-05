import 'package:flutter_intership_practice_task2/controllers/splash_controller.dart';
import 'package:get/get.dart';



class AppBindings extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => SplashController(),);
    // Theme Controller


  }

}