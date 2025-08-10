import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:goldapp/App_Constant/App_Color.dart';
import 'package:goldapp/Utile/Routes/Routes.dart';
import 'package:goldapp/View/Gold_View.dart';
class LoginController extends GetxController {
  var login=0.obs;
  var isChecked=false.obs;
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  //var  isHide=false.obs;
  void navigate() {
    print('-------------------------1');
    if (emailController.text == "toheed@gmail.com" &&
        passController.text == "112233") {
      // emailController.text;
     Get.offAndToNamed(AppRoutes.goldView);
    }
    else {
      Get.snackbar(
          "wrong password", "", backgroundColor: AppColors.orangecolors,colorText: Colors.red);

      //   }
      //   if(isHide.value==true){
      //     isHide.value=false;
      //   }
      //   else{
      //     isHide.value=true;
      //   }
      // }

    }
  }
  void handleLogin() {

    isChecked.value= !isChecked.value;
  }

  }
