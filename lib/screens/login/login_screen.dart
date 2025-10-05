import 'package:flutter/material.dart';
import 'package:flutter_intership_practice_task2/screens/ChangeTheme/change_theme_screen.dart';
import 'package:flutter_intership_practice_task2/screens/changeLanguage/change_language_screen.dart';
import 'package:flutter_intership_practice_task2/screens/home/home_screen.dart';
import 'package:get/get.dart';

import '../../utils/constant/colors.dart';
import '../../utils/constant/texts.dart';
import '../../utils/shape/custom_shape.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: CustomScaffold(
        title: UText.loginTitle,
        child: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: Get.height / 400),
              //Email Label
            Text(UText.loginEmail,style: TextStyle(color: Theme.of(context).primaryColor,fontSize: 20,
                fontWeight: FontWeight.bold),),
              SizedBox(height: Get.height / 66.6),
              //Email Label
              TextField(
                decoration: InputDecoration(
                  hintText: "Enter Your Email",
                  hintStyle: TextStyle(color: isDark?Colors.grey:UColors.textBlack),
                  prefixIcon: Icon(Icons.email_outlined),
                  fillColor: Colors.grey.shade200,
                  hoverColor: Colors.grey.shade200,
                  focusColor: Colors.grey.shade200,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: Get.height / 36.36),
              //Password Label
              Text(UText.loginPassword,style: TextStyle(color: Theme.of(context).primaryColor,fontSize: 20,
                  fontWeight: FontWeight.bold),),
              //Password Label
              SizedBox(height: Get.height / 66.6),
              //Password TextField
              TextField(
                decoration: InputDecoration(
                  hintText: "Enter Your Password",
                  hintStyle: TextStyle(color: isDark?Colors.grey:UColors.textBlack),
                  prefixIcon: Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                   hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onPressed: (){},
                    icon: Icon(Icons.visibility),
                  ),
                  fillColor: Colors.grey.shade200,
                  hoverColor: Colors.grey.shade200,
                  focusColor: Colors.grey.shade200,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              //Password TextField
              SizedBox(height: Get.height / 36.36),
              //Forget Password
              Align(
                alignment: Alignment.topRight,
                child: Text(
                  UText.forgetPassword,style: TextStyle(color: Theme.of(context).primaryColor,fontSize: 20,
                    fontWeight: FontWeight.bold),),
              ),
              //Forget Password
              SizedBox(height: Get.height / 36.36),
              /*LoginButton*/
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: ElevatedButton(onPressed: (){
                  Get.to(HomeScreen(),);
                },
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    foregroundColor: Theme.of(context).scaffoldBackgroundColor,
                    backgroundColor: UColors.primary,
                    padding: EdgeInsets.symmetric(vertical: 18),
                    minimumSize: Size(Get.width, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(UText.loginButtonText,style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,

                  ),),),
              ),
              /*LoginButton*/

              SizedBox(height: Get.height / 36.36),
              /*AppChangeThemeIcon*/
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: UColors.primary,
                    ),
                    child: IconButton(
                      icon: Icon(
                        isDark ? Icons.dark_mode : Icons.light_mode,
                        size: 15,
                        color: isDark ? UColors.textBlack : UColors.textWhite,
                      ),
                      onPressed: () {
Get.to(ChangeThemeScreen(),);
                      },
                    ),
                  ),
                  SizedBox(width:20),
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: UColors.primary,
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.language,
                        size: 15,
                        color: isDark ? UColors.textBlack : UColors.textWhite,
                      ),
                      onPressed: () {
                        Get.toNamed('/changelanguage');
                      },
                    ),
                  ),
                ],
              ),

              /*AppChangeThemeIcon*/
              SizedBox(height: Get.height / 36.36),
              /*last portion start here*/
              Row(children: [
                Text(UText.alreadyHaveAnAccount,style: TextStyle(
                  color:UColors.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),),
                SizedBox(width: 10,),
                GestureDetector(
                  onTap: (){

                  },
                  child: Text(UText.signUpText,style: TextStyle(
                    color: UColors.textBlack,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),),
                ),
              ],),
              /*last portion end here*/

          ],),
        ),
      ),
    );
  }
}

