import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:miniproject/AdminScreens/Dashboard.dart';
import 'package:miniproject/Controller/GetUserDataController.dart';
import 'package:miniproject/Controller/LoginController.dart';
import 'package:miniproject/Screens/Home.dart';
import 'package:miniproject/Screens/Welcome.dart';
import 'package:miniproject/Screens/signup.dart';
import 'package:miniproject/constant.dart';

class LoginScreen extends StatelessWidget {
    final _formkey = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  LoginController loginController = Get.put(LoginController());
  GetUserDataController getUserDataController = Get.put(GetUserDataController());
   LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
       return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Form(
            key: _formkey,
            child: Column(
              children: [
                SizedBox(height: 40),
                Text(
                  "Welcome back!",
                  style: TextStyle(
                    fontSize: 22,
                    color: AppConstant.DarkColor,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.8,
                  ),
                ),
                Text(
                  "Login to your Account",
                  style: TextStyle(
                    fontSize: 12,
                    color: const Color.fromARGB(255, 78, 78, 78),
                  ),
                ),
                SizedBox(height: 30),
                // Text("Your Name", style: TextStyle(fontSize: 14, color: AppConstant.DarkColor), ),
               
                SizedBox(height: 15),
                Container(
                  margin: EdgeInsets.only(left: 20, right: 20),
                  child: TextFormField(
                    controller: email,
                    textAlignVertical: TextAlignVertical.center,
            
                    decoration: InputDecoration(
                      // labelText: "Your Name",
                      hintText: "abc@gmail.com",
                      hintStyle: TextStyle(fontSize: 12),
                      maintainHintSize: true,
                      // label: Text("Your Name", style: TextStyle(fontSize: 12, color: AppConstant.DarkColor),),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                        borderRadius: BorderRadius.circular(14.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppConstant.AppMainColor,
                          width: 2,
                        ),
                      ),
                      prefixIcon: Icon(Icons.email, size: 20),
                    ),
                     validator: (value){
                      if( value == null || value.isEmpty){
                        return "Please Enter Your Email";
                      }else if(!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value)){
                        return "Invalid Email";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 15),
                Container(
                  margin: EdgeInsets.only(left: 20, right: 20),
                  child: TextFormField(
                    obscureText: true,
                    controller: password,
                    textAlignVertical: TextAlignVertical.center,
            
                    decoration: InputDecoration(
                      // labelText: "Your Name",
                      hintText: "*********",
                      hintStyle: TextStyle(fontSize: 12),
                      maintainHintSize: true,
                      // label: Text("Your Name", style: TextStyle(fontSize: 12, color: AppConstant.DarkColor),),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                        borderRadius: BorderRadius.circular(14.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppConstant.AppMainColor,
                          width: 2,
                        ),
                      ),
                      prefixIcon: Icon(Icons.password, size: 20),
                      suffixIcon: Icon(Icons.visibility, size: 20),
                    ),
                    validator: (value){
                      if( value == null || value.isEmpty){
                        return "Please Enter Your Password";
                      }else if(!RegExp(r'.{8,}').hasMatch(value)){
                        return "Your Password must contain atleast 8 characters";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 15),

                SizedBox(height: 30),
                Container(
                  height: 40,
                  width: double.infinity,
                  margin: EdgeInsets.only(left: 20, right: 20),
            
                  child: ElevatedButton(
                    onPressed: () async{
                        if(_formkey.currentState!.validate()){
                        String uemail = email.text.trim();
                        String upass = password.text.trim();
                        UserCredential? userCredential = await loginController.LoginMethod(uemail, upass);
                        if(userCredential !=null){
                          var uData = await getUserDataController.getUserData(userCredential.user!.uid);
                            if(userCredential.user!.emailVerified){

                            if(uData[0]["isAdmin"] == true){
                                Get.snackbar("Success", "Login successfully");
                             Get.to(AdminDashboard());
                            }else{
                                      Get.snackbar("Success", "Login successfully");
                             Get.to(HomeScreen());
                            }
                          }
                          else{
                             Get.snackbar("Ooppss", "Email not verified");
                             Get.to(LoginScreen());
                          }
                    
                    }}},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 2, 82, 4),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                    ),
                    child: Text("Login", style: TextStyle(fontSize: 18)),
                  ),
                ),
                 SizedBox(height: 8,),
                Center(
                  child: RichText(text: TextSpan(
                    text: "Create new Account",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12
                    ),
                    children: [
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                        ..onTap = (){
                          Get.to(SignupScreen());
                        },
                        text: "SignUp",
                        style: TextStyle(
                          color: AppConstant.AppMainColor,
                          fontSize: 12
                        )
                      )
                    ]
                  )),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}