

import 'package:get/get.dart';

class CheckBoxControler extends GetxController{
  var isCheck=false.obs;

  void checked(){
    isCheck.value=!isCheck.value;
  }
}