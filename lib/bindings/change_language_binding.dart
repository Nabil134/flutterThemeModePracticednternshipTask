import 'package:get/get.dart';


class ChangeLanguageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChangeLanguageBinding>(() => ChangeLanguageBinding());
  }
}
