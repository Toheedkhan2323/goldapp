import 'package:flutter/material.dart';
import 'package:goldapp/App_Constant/App_Color.dart';

class ButtonWidget extends StatelessWidget {
  String text;
  VoidCallback ontap;
  double height;
  double width;
  double fontSize;
  FontWeight fontWeight;
  Color color;
  ButtonWidget({super.key,required this.text,required this.ontap,
  this.height=10,this.width=4,
    this.fontSize=4,this.fontWeight=FontWeight.w100,
    this.color=Colors.black
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(onTap: ontap,
      child: Container(
        height: 40,
        width: 150,
        decoration: BoxDecoration(
          color: color,
              borderRadius: BorderRadius.circular(10)
        ),
        child: Center(
          child: Text(text,style: TextStyle(
            color: AppColors.whitecolors,fontSize: 15,fontWeight: FontWeight.w600
          ),),
        ),
      ),
    );
  }
}
