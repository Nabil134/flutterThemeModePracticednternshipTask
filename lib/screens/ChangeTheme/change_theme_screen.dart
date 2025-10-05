import 'package:flutter/material.dart';
import 'package:flutter_intership_practice_task2/controllers/change_theme_controller.dart';
import 'package:flutter_intership_practice_task2/utils/shape/custom_shape.dart';
import 'package:get/get.dart';

import '../../utils/constant/colors.dart';
import '../../utils/constant/texts.dart';

class ChangeThemeScreen extends StatelessWidget {
   ChangeThemeScreen({super.key});
   final changeThemeController = Get.find<ChangeThemeController>();



   @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScaffold(
        title: UText.changeThemeTitle,
        child: Column(children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14,vertical: 14),
            decoration: BoxDecoration(
borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.grey,
                width: 2,
              ),
            ),
            child: Obx(
              ()=> Column(
                children: [

                  CustomRadioButton(
                    title: "light Mode",
                    onTap: (){
                      changeThemeController.changeTheme(false);
                    },
                    isSelected: !changeThemeController.isDarkMode.value,
                  ),
                  SizedBox(height: 10),

                  CustomRadioButton(
                    title: "Dark Mode",
                    onTap: (){
                      changeThemeController.changeTheme(true);
                    },
                    isSelected: changeThemeController.isDarkMode.value,
                  ),
                ],
              ),
            ),
          ),

        ],),
      ),
    );
  }
}
/*CustomRadioButton start here*/
class CustomRadioButton extends StatelessWidget {
   CustomRadioButton({
    super.key, required this.title,
     required this.onTap, required this.isSelected,
  });
final String title;
 final VoidCallback  onTap;
 final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(children: [
        Container(
          height: 20,
          width: 20,
          padding: EdgeInsets.all(2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected?Colors.black:Colors.grey,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              color: isSelected?Colors.black:Colors.grey,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        SizedBox(width: 12,),
        Expanded(
          child: Text(title,style: TextStyle(
            fontSize: 16,
              color: isSelected?Colors.black:Colors.grey,
          ),),
        ),
      ],),
    );
  }
}
/*CustomRadioButton start here*/