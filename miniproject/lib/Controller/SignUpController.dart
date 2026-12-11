import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:miniproject/Models/UserModel.dart';

class SignUpController extends GetxController {
  FirebaseAuth auth = FirebaseAuth.instance;
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<UserCredential?> SignUpMethod(
    String UserName,
    String UserEmail,
    String UserPassword,
    String Location,
  ) async {
    try {
      //Firebase Auth is used to create authentication in Firebase
      UserCredential userCredential = await auth.createUserWithEmailAndPassword(
        email: UserEmail,
        password: UserPassword,
      );
      await userCredential.user!.sendEmailVerification();

      //Firestore is used to insert data into Firestore database
      UserModel userModel = UserModel(
        UId: userCredential.user!.uid,
        UserName: UserName,
        UserEmail: UserEmail,
        UserPassword: UserPassword,
        Location: Location,
        isAdmin: false,
      );
      firestore
          .collection("user")
          .doc(userCredential.user!.uid)
          .set(userModel.toMap());
    } on FirebaseAuthException catch (error) {
      Get.snackbar("Error", error.message ?? "Something went wrong");
    }
  }
}
