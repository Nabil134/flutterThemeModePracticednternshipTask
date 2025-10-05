import 'package:flutter/material.dart';
import 'package:flutter_intership_practice_task2/utils/constant/colors.dart';

class UAppTheme{
  UAppTheme._();
  /*lightTheme*/
static ThemeData lightTheme=ThemeData(
  useMaterial3: true,
  primaryColor: UColors.primary,
  scaffoldBackgroundColor: UColors.light,
  brightness: Brightness.light,
  appBarTheme: AppBarTheme(
    backgroundColor: UColors.primary, // AppBar color
    foregroundColor: Colors.white,    // Text/Icon color
    centerTitle: true,
    elevation: 0,
  ),

);
/*lightTheme*/
/*darkTheme*/

  static ThemeData darkTheme=ThemeData(
    useMaterial3: true,
    primaryColor: UColors.primary,
    scaffoldBackgroundColor: UColors.dark,
    brightness: Brightness.dark,
    appBarTheme: AppBarTheme(
      backgroundColor: UColors.primary,
      foregroundColor: UColors.dark,
      centerTitle: true,
      elevation: 0,
    ),
  );
/*darkTheme*/
}