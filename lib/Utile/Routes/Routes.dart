
import 'package:get/get.dart';
import 'package:goldapp/View/Gold_View.dart';
import 'package:goldapp/View/Login_Ui.dart';
import 'package:goldapp/View/Splash_Screen.dart';

class AppRoutes {

  static String splashScreen='/';
  static String loginScreen='/Login_Screen';
  static String goldView='/GoldView';

  static final Page=[
    GetPage(name: splashScreen, page: ()=>SpalshScreen()),
    GetPage(name: loginScreen, page: ()=>LoginScreen()),
    GetPage(name: goldView, page: ()=> GoldView()),
  ];

}