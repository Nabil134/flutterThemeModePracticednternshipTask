import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constant/colors.dart';

class CustomScaffold extends StatelessWidget {
  const CustomScaffold({
    super.key,
     this.child,
    this.title,
  });
final Widget? child;
final String? title;


  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: Get.height,
      width: Get.width,
      padding: EdgeInsets.only(top: 50),
      color: UColors.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /*first portion start here*/
          Padding(
            padding:  EdgeInsets.only(left: 30),
            child: Text(title!,style:
            TextStyle(color: Theme.of(context).scaffoldBackgroundColor,fontSize: 40,fontWeight: FontWeight.bold),),
          ),
          /*first portion end here*/
          SizedBox(height: Get.height/20,),
          /*second portion start here*/
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14,vertical: 14),
              width: Get.width,
              decoration: BoxDecoration(
                color:  Theme.of(context).scaffoldBackgroundColor,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(10),
                  topLeft: Radius.circular(10),
                ),
              ),
              child: child,
            ),
          ),
          /*second portion end here*/
        ],),
    );
  }
}
