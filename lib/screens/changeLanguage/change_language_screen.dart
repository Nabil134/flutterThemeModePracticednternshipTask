import 'package:flutter/material.dart';
import 'package:flutter_intership_practice_task2/controllers/change_language_controller.dart';
import 'package:flutter_intership_practice_task2/services/localization_service.dart';
import 'package:flutter_intership_practice_task2/utils/shape/custom_shape.dart';
import 'package:get/get.dart';



import '../../utils/constant/texts.dart';

class ChangeLanguageScreen extends StatelessWidget {
  ChangeLanguageScreen({super.key});
  final changeLanguageController = Get.put(ChangeLanguageController(),);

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
            child:Obx(
                  () => Column(
                children: LocalizationService.langs.map((lang) =>
                    CustomRadioButton(
                      title: lang,
                      onTap: () => changeLanguageController.changeLanguage(lang),
                      isSelected: changeLanguageController.selectedLanguage.value == lang,
                    )
                ).toList(),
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