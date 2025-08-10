import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:goldapp/App_Constant/App_Color.dart';
import 'package:goldapp/Utile/Routes/Routes.dart';
class SpalshScreen extends StatelessWidget {
  SpalshScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3),(){
      Get.offAllNamed(AppRoutes.loginScreen);
    });

    return Scaffold(
      backgroundColor: AppColors.yellowcolors,
      body: Center(
        child: Row(
          children: [SizedBox(width: 120,),
            AnimatedTextKit(animatedTexts: [
              TypewriterAnimatedText('This is my GoldApp ',
              textStyle: TextStyle(
                fontSize: 40,fontWeight: FontWeight.bold,color: AppColors.whitecolors
              )),




            ]),

            ])

        ),

    );
  }
}
