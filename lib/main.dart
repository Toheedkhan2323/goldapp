import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:goldapp/App_Constant/App_Color.dart';
import 'package:goldapp/Utile/Routes/Routes.dart';
import 'package:goldapp/View/CheckBox_Ui.dart';
import 'package:goldapp/View/Gold_View.dart';
import 'package:goldapp/View/Login_Ui.dart';
import 'package:goldapp/View/Splash_Screen.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
     // home:  ,
      initialRoute: AppRoutes.splashScreen,
      getPages: AppRoutes.Page
    );
        }
}


