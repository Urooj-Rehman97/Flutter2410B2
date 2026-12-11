import 'dart:async';

import 'package:flutter/material.dart';
import 'package:miniproject/Screens/Welcome.dart';
import 'package:miniproject/constant.dart';

class SplashScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState(){
    super.initState();
    Timer(Duration(seconds: 10), (){
       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
        return WelcomeScreen();
       }));
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // color: Colors.green,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/splashbackground.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Text(
            "LeafLux",
            style: TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontFamily: AppConstant.AppFont,
            ),
          ),
        ),
      ),
    );
  }
}
