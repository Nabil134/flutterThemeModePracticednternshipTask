import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/constant/colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: Text('Intership Task Practice for change Theme And change Language'),
        centerTitle: true,
      ),
      body:Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Text('hi_name'.tr,style: TextStyle(
            color: isDark?UColors.textWhite:UColors.textBlack,
          ),),

          Text('proficient'.tr,style: TextStyle(
            color: isDark?UColors.textWhite:UColors.textBlack,
          ),),
          Text('flutter_dev'.tr,style: TextStyle( color: isDark?UColors.textWhite:UColors.textBlack,),),
          Text('love_code'.tr,style: TextStyle( color: isDark?UColors.textWhite:UColors.textBlack,),),
        ],),
      ),
    );

  }
}
