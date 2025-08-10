import 'package:flutter/material.dart';
//import 'package:getproject/constan_color/Colors.dart';
import 'package:goldapp/App_Constant/App_Color.dart';

class Logintextfieldwidget extends StatelessWidget {
  final String hinttext;
  final IconData icon;
  TextEditingController Controller;
  double height;
  double width;
  Logintextfieldwidget({super.key,
    this.height=3,this.width=4,
    required this.hinttext, this.icon=Icons.abc,required this.Controller
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 300,
      decoration: BoxDecoration(
          color: AppColors.whitecolors,
          borderRadius: BorderRadius.circular(10)
      ),
      child: TextFormField(
        controller: Controller,
        decoration: InputDecoration(
            hintText: hinttext,
            suffixIcon: Icon(icon)
        ),
      ),
    );
  }
}