import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/Controller/SignUpController.dart';
import 'package:miniproject/Screens/Welcome.dart';
import 'package:miniproject/Screens/login.dart';
import 'package:miniproject/constant.dart';

class SignupScreen extends StatelessWidget {
  final _formkey = GlobalKey<FormState>();
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController location = TextEditingController();
  SignUpController signUpController = Get.put(SignUpController());
  SignupScreen({super.key});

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
                  "Create Account",
                  style: TextStyle(
                    fontSize: 22,
                    color: AppConstant.DarkColor,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.8,
                  ),
                ),
                Text(
                  "Let's Create Account Together",
                  style: TextStyle(
                    fontSize: 12,
                    color: const Color.fromARGB(255, 78, 78, 78),
                  ),
                ),
                SizedBox(height: 30),
                // Text("Your Name", style: TextStyle(fontSize: 14, color: AppConstant.DarkColor), ),
                Container(
                  margin: EdgeInsets.only(left: 20, right: 20),
                  child: TextFormField(
                    controller: name,
                    textAlignVertical: TextAlignVertical.center,
                    decoration: InputDecoration(
                      // labelText: "Your Name",
                      hintText: "Abc",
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
                      prefixIcon: Icon(Icons.people, size: 20),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Your Name";
                      } else if (value.length < 3) {
                        return "User Name must contain atleast 3 letters";
                      }
                      return null;
                    },
                  ),
                ),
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
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Your Email";
                      } else if (!RegExp(
                        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                      ).hasMatch(value)) {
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
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Your Password";
                      } else if (!RegExp(r'.{8,}').hasMatch(value)) {
                        return "Your Password must contain atleast 8 characters";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 15),
                Container(
                  margin: EdgeInsets.only(left: 20, right: 20),
                  child: TextFormField(
                    controller: location,
                    textAlignVertical: TextAlignVertical.center,

                    decoration: InputDecoration(
                      // labelText: "Your Name",
                      hintText: "Current Location",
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
                      // prefix: SizedBox(width: 30,),
                      prefixIcon: Icon(Icons.location_on, size: 20),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Must add your current Location";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 30),
                Container(
                  height: 40,
                  width: double.infinity,
                  margin: EdgeInsets.only(left: 20, right: 20),

                  child: ElevatedButton(
                    onPressed: () async {
                      if (_formkey.currentState!.validate()) {
                        String uname = name.text.trim();
                        String uemail = email.text.trim();
                        String upass = password.text.trim();
                        String loc = location.text.trim();

                        UserCredential? userCredential =
                            await signUpController.SignUpMethod(
                              uname,
                              uemail,
                              upass,
                              loc,
                            );

                            if(userCredential != null){
                              Get.snackbar("Success", "User Register Successfully! Please Verify Your Email");
                              Get.to(LoginScreen());
                            }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 2, 82, 4),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                    ),
                    child: Text("Sign Up", style: TextStyle(fontSize: 18)),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  height: 40,
                  width: double.infinity,
                  margin: EdgeInsets.only(left: 20, right: 20),

                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      // backgroundColor: Colors.transparent,
                      foregroundColor: const Color.fromARGB(255, 2, 82, 4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                    ),
                    child: Text(
                      "Sign In with Google",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "Already have an Account?",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                      children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Get.to(LoginScreen());
                            },
                          text: "Login",
                          style: TextStyle(
                            color: AppConstant.AppMainColor,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
