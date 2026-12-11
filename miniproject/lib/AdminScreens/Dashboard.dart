import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/Screens/login.dart';

class AdminDashboard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text("Welcome Admin Dashboard"),
          ElevatedButton(onPressed: (){
            FirebaseAuth auth = FirebaseAuth.instance;
            auth.signOut();
            Get.to(LoginScreen());
          }, child: Text("Logout"))
        ],
      ),
    );;
  }
}