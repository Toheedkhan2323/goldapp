import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:goldapp/App_Constant/App_Color.dart';
import 'package:goldapp/Controller/Login_Controller.dart';
import 'package:goldapp/Utile/Button_Widget.dart';
import 'package:goldapp/Utile/TextfielWidget.dart';
import 'package:roundcheckbox/roundcheckbox.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    LoginController loginscreenController =Get.put(LoginController());
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.yellowshadow,

      body: Column(
        children: [SizedBox(height: 300,),
          Row(
            children: [SizedBox(width: 100,),
              Text("Gold",style: TextStyle(fontSize: 40,fontWeight:
              FontWeight.bold,color: AppColors.orangecolors),),
              Text("App",style: TextStyle(color:
              AppColors.whitecolors,fontSize: 40,
                fontWeight: FontWeight.bold,),)
            ],
          ),
          SizedBox(height: 80,),

          Logintextfieldwidget(hinttext: "Enter your email",
            Controller: loginscreenController.emailController,height: 50,
            width: 300,),
          SizedBox(height: 10,),
          Logintextfieldwidget(hinttext: "Enter your password",
            Controller: loginscreenController.passController,
            height: 50,width: 300,
            icon:Icons.remove_red_eye,
          ),
          SizedBox(height: 20,),
          Row(
            children: [SizedBox(width: 10,),
              // Text("Terms"),
              // RoundCheckBox(onTap:(isChecked){
              //   loginscreenController.isChecked.value;
              // })
              Text("Terms",style: TextStyle(color: AppColors.blackcolors,
              fontWeight: FontWeight.w600,fontSize: 15),),
              Obx(()=>Checkbox(
                activeColor: loginscreenController.isChecked.value?AppColors.greencolors:
                  AppColors.bluecolors,
                  checkColor: loginscreenController.isChecked.value?AppColors.yellowcolors:
                  AppColors.redcolors,
                  value: loginscreenController.isChecked.value,
                  onChanged:(value){
                loginscreenController.isChecked.value=value!;
              }
              ),
              ),
            ],
          ),
          ButtonWidget(text: "Login", ontap:(){
            loginscreenController.navigate();
            //Get.offAllNamed('/GoldView');
          },
            height: 50,width: 300,color: AppColors.whitecolors,fontSize: 20,
            fontWeight: FontWeight.w400,)
        ],
      ),
    );
  }
}