import 'package:flutter/material.dart';
import 'package:goldapp/App_Constant/App_Color.dart';
//import 'package:goldprjoc/ConstantApp/App_Colors.dart';

class Textformfieldwidget extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  const Textformfieldwidget({super.key,required this.hintText,required this.controller});

  @override
  Widget build(BuildContext context) {
    return
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 38.0,vertical: 15),
        child: Container(
          height: 50,
          width: 300,
          decoration: BoxDecoration(
              color: AppColors.orangecolors,
              borderRadius: BorderRadius.circular(10)
          ),
          child: TextFormField(
            controller: controller,
            decoration: InputDecoration(
                hintText: hintText,
                hintStyle: TextStyle(color: AppColors.blackcolors)
            ),
          ),
        ),

      );
  }
}