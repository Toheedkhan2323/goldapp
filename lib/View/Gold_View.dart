import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:goldapp/App_Constant/App_Color.dart';
import 'package:goldapp/Controller/Gold_Controller.dart';
import 'package:goldapp/Utile/Button_Widget.dart';
import 'package:goldapp/Utile/TextformfieldWidget.dart';
import 'package:goldapp/View/Login_Ui.dart';

class GoldView extends StatelessWidget {
  const GoldView({super.key});

  @override
  Widget build(BuildContext context) {
    GoldController goldController =Get.put(GoldController());
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text("GoldApp",style: TextStyle(color: AppColors.whitecolors,fontWeight: FontWeight.w600,
            fontSize: 30),),
        centerTitle: true,
        backgroundColor: AppColors.orangecolors,
      ),
      backgroundColor: AppColors.yellowshadow,
      drawer: Drawer(
        backgroundColor: AppColors.orangecolors,
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                    color: AppColors.yellowshadow
                ),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: AssetImage("assets/download.jpg"),
                ),
                accountName:Text(""
                    "Toheed khan",style: TextStyle(color: AppColors.blackcolors,fontSize:
                15,fontWeight: FontWeight.w500),
                ), accountEmail: Text("toheedkhan@gmail.com",
            style: TextStyle(color: AppColors.blackcolors),)),

            ListTile(
              onTap: (){
                Get.back();
              },
              leading: Icon(Icons.home),
              title: Text("Home",style: TextStyle(color: AppColors.blackcolors,fontSize:
              15,fontWeight: FontWeight.w500),),
              trailing: Icon(Icons.arrow_back_ios),
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Setting",style: TextStyle(color: AppColors.blackcolors,fontSize:
              15,fontWeight: FontWeight.w500),),
              trailing: Icon(Icons.arrow_back_ios),
            ),
            ListTile(
              leading: Icon(Icons.login),
              title: Text("Logout",style: TextStyle(color: AppColors.blackcolors,fontSize:
              15,fontWeight: FontWeight.w600),),
              trailing:IconButton(onPressed: (){
                Get.defaultDialog(backgroundColor: AppColors.yellowcolors,
                    title: "Are you sure?",titleStyle: TextStyle(color: AppColors.blackcolors,fontSize:
                    24,fontWeight: FontWeight.w600),content: Column(
                  children: [
                    Text("You want to logout?",style: TextStyle(color: AppColors.blackcolors,fontSize:
                    15,fontWeight: FontWeight.w500),)
                  ],),
                  actions: [
                    Row(children: [
                      TextButton(onPressed: (){
                        Get.back();
                      }, child: Text("No",style: TextStyle(color: AppColors.blackcolors,fontSize:
                      20,fontWeight: FontWeight.w600),)),
                      TextButton(onPressed: (){
                        Get.to(()=>LoginScreen());
                      }, child: Text("Yes",style: TextStyle(color: AppColors.blackcolors,fontSize:
                      20,fontWeight: FontWeight.w600),)),
                    ],)
                  ]
                );
              }, icon:Icon(Icons.arrow_back_ios_new))
            )
          ],
        ),
      ),
      body: Column(
        children: [SizedBox(height: 40,),
          Textformfieldwidget(hintText: "Tola price", controller:
          goldController.tolaPriceController ),
          Textformfieldwidget(hintText: "Tola Quantity",
              controller: goldController.tolaQuantityController),
          Textformfieldwidget(hintText: "Gram Quantity",
              controller:goldController.GrameQuantityController),
          Textformfieldwidget(hintText: "Total ratti",
              controller: goldController.totalrattiQuantityController),
          Textformfieldwidget(hintText: "Total Point",
              controller: goldController.totalPointQuantityController),


          Card(
              elevation: 4,
              color: AppColors.lightyellowcolors.withOpacity(0.2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Obx(()=>Text(
                  'Total Price: ${goldController.result.value.toString()}',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.yellowcolors,
                  ),
                ),
                ),
              )),

          SizedBox(height: 70,),
          ButtonWidget(text: "Calculate",ontap: (){
            //Get.to(()=>GoldView(),transition: Transition.leftToRight,duration: Duration(seconds: 1));
            //Get.defaultDialog(title: "Conformation",content:Text("data"));
            goldController.calculateButton();
          },height: 40,
            width: 180,color: AppColors.whitecolors,
            fontWeight: FontWeight.w600,fontSize: 20,),
          SizedBox(height: 10,),
          ButtonWidget(text: "Clear",ontap: (){
            Get.defaultDialog(
                backgroundColor: Colors.orange,
                buttonColor: AppColors.yellowcolors,
                title: 'Are you sure to clear?',
                // titleStyle: TextStyle(color: Colors.redAccent),
                content: Text('Clear all the fields'),
                actions: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(onPressed: (){
                        Get.back();
                      },child:Text('No',style: TextStyle(color: Colors.orange.shade900),) ,),

                      TextButton(onPressed: (){
                        goldController.clear();
                        Get.back();
                      },child:Text('Yes',style: TextStyle(color: Colors.orange.shade900)) ,),

                    ],),
                ]
            );
            //goldController.clear();
          },height: 40,
            width: 180,color: AppColors.whitecolors,
            fontWeight: FontWeight.w600,fontSize: 20,),
          SizedBox(height: 10,),

        ],
      ),
    );
  }
}