import 'package:flutter/material.dart';
import 'package:miniproject/constant.dart';

class WelcomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              const Color.fromARGB(172, 90, 139, 112),
              AppConstant.DarkColor,
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              height: 380,
              padding: EdgeInsets.only(top: 350),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/welcome2.jpg"),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(100.0),
                ),
              ),
              child: Container(
                width: 100,
                // color: Colors.black,
                child: const Text(
                  "Buy Your Favorite Palnts, Only Here!",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppConstant.AppMainColor,
                  ),
                  softWrap: true,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Container(
              height: 40,
              width: 200,

              child: ElevatedButton(
                onPressed: () {},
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
            SizedBox(height: 10),
            Container(
              height: 40,
              width: 200,

              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  side: BorderSide(
                    color: const Color.fromARGB(255, 2, 82, 4),
                    width: 2,
                  ),
                ),
                child: Text("Signup", style: TextStyle(fontSize: 18)),
              ),
            ),
            SizedBox(height: 10),
            TextButton(
              onPressed: () {},
              child: Text(
                "Guest",
                style: TextStyle(
                  fontSize: 16,
                  color: const Color.fromARGB(255, 2, 82, 4),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
