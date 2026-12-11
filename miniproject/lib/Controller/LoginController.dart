import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/constant.dart';

class LoginController extends GetxController {
  FirebaseAuth auth = FirebaseAuth.instance;
  Future<UserCredential?> LoginMethod(
    String UserEmail,
    String UserPassword,
  ) async {
    try {
      UserCredential userCredential = await auth.signInWithEmailAndPassword(
        email: UserEmail,
        password: UserPassword,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      Get.snackbar(
        "Error",
        e.message ?? "Something went wrong",
        backgroundColor: AppConstant.AppMainColor,
        colorText: Colors.white,
      );
    }
  }
}
