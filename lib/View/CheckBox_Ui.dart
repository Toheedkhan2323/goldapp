import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:goldapp/App_Constant/App_Color.dart';
import 'package:goldapp/Controller/CheckBox_Controller.dart';
import 'package:goldapp/Utile/BoldTextWidget.dart';
import 'package:goldapp/Utile/Button_Widget.dart';
import 'package:goldapp/Utile/Routes/Routes.dart';

class CheckboxUi extends StatelessWidget {
  const CheckboxUi({super.key});

  @override
  Widget build(BuildContext context) {
    CheckBoxControler checkBoxControler=Get.put(CheckBoxControler());
    return Scaffold(
      appBar: AppBar(
        title: Text("CheckBox"),
        backgroundColor: AppColors.orangecolors,
      ),
      body: Column(
        children: [SizedBox(height: 70,),
          Container(
            height: 300,
            width: 400,
            decoration: BoxDecoration(
              color: AppColors.orangecolors,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
            Boldtextwidget(text: "Pivacy Policy",fontWeight: FontWeight.w600,fontSized: 27,color: AppColors.redcolors,),
                Boldtextwidget(text: "Our Privacy Policy ensures that your personal information is protected and handled with care."
                    " We do not collect unnecessary data and never share your details with third parties without your consent."
                    " All information is stored securely and only used to improve your experience. "
                    "Your trust and privacy are our top priorities.",fontSized: 15,),
                Row(
                  children: [
                    Obx(()=>Checkbox(value: checkBoxControler.isCheck.value, onChanged:(value){
                        checkBoxControler.checked();
                      }),
                    ),
                    Text("this terms is allow to home"),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 15,),
         Container(child:   Obx(()=>checkBoxControler.isCheck.value? ButtonWidget(text: "Next",color: Colors.orange, ontap: (){
           Get.offAndToNamed(AppRoutes.goldView);
         }):ButtonWidget(text: "Next",color: Colors.grey, ontap: (){

         }),)
         )
        ],
      )
    );
  }
}
