import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crud/display.dart';
import 'package:flutter/material.dart';

class InsertData extends StatefulWidget {
  const new({super.key});

  @override
  State<InsertData> createState() => _InsertDataState();
}

class _InsertDataState extends State<InsertData> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController location = TextEditingController();
  FirebaseFirestore db = FirebaseFirestore.instance;
  void addData(){
  try {
    db.collection("Users").add({
      "UserName": name.text.trim(),
      "UserEmail": email.text.trim(),
      "UserPassword": password.text.trim(),
      "Location": location.text.trim(),
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("you're register successfully")));
    Navigator.push(context, MaterialPageRoute(builder: (context){
      return DisplayUsers();
    }));

    
  } catch (e) {
    
  }
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 40),
            Text(
              "Create Account",
              style: TextStyle(
                fontSize: 22,
                color: Colors.green,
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
              height: 40,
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
                      color: const Color.fromARGB(255, 22, 49, 23),
                      width: 2,
                    ),
                  ),
                  prefixIcon: Icon(Icons.people, size: 20),
                ),
              ),
            ),
            SizedBox(height: 15),
            Container(
              height: 40,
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
                      color: const Color.fromARGB(255, 22, 49, 23),
                      width: 2,
                    ),
                  ),
                  prefixIcon: Icon(Icons.email, size: 20),
                ),
              ),
            ),
            SizedBox(height: 15),
            Container(
              height: 40,
              margin: EdgeInsets.only(left: 20, right: 20),
              child: TextFormField(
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
                      color: const Color.fromARGB(255, 22, 49, 23),
                      width: 2,
                    ),
                  ),
                  prefixIcon: Icon(Icons.password, size: 20),
                  suffixIcon: Icon(Icons.visibility, size: 20),
                ),
              ),
            ),
            SizedBox(height: 15),
            Container(
              height: 40,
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
                      color: const Color.fromARGB(255, 22, 49, 23),
                      width: 2,
                    ),
                  ),
                  // prefix: SizedBox(width: 30,),
                  prefixIcon: Icon(Icons.location_on, size: 20),
                ),
              ),
            ),
            SizedBox(height: 30),
            Container(
              height: 40,
              width: double.infinity,
              margin: EdgeInsets.only(left: 20, right: 20),

              child: ElevatedButton(
                onPressed: () {
                  // print(name.text.trim());
                  // print(email.text.trim());
                  // print(password.text.trim());
                  // print(location.text.trim());
                  addData();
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
          ],
        ),
      ),
    );
  }
}