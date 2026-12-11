import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/Screens/SplashScreen.dart';
import 'package:miniproject/Screens/signup.dart';
import 'package:miniproject/firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      // home: SplashScreen(),
      home: SignupScreen(),
    )
  );
}