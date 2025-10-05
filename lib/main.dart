import 'package:flutter/material.dart';
import 'package:flutter_intership_practice_task2/my_app.dart';
import 'package:flutter_intership_practice_task2/services/localization_service.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
 await LocalizationService.loadTranslations();
  runApp( MyApp(),);
}

