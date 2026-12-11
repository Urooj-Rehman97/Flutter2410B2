import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class GetUserDataController extends GetxController{
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  Future<List<QueryDocumentSnapshot>> getUserData(String UId) async{
  final QuerySnapshot userData = await firestore.collection("user").where("UId", isEqualTo: UId).get();
  return userData.docs;

  }
}