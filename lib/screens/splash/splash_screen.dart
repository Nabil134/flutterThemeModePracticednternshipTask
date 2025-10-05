import 'package:flutter/material.dart';
import 'package:flutter_intership_practice_task2/controllers/splash_controller.dart';
import 'package:flutter_intership_practice_task2/utils/constant/images.dart';
import 'package:get/get.dart';

import '../../utils/constant/colors.dart';

class SplashScreen extends StatelessWidget {
   SplashScreen({super.key});
   SplashController splashController = Get.find<SplashController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:UColors.primary,
      body: Center(child: Image.asset(UImages.logoImage,color:Theme.of(context).scaffoldBackgroundColor,),),
    );
  }
}
