import 'package:flutter/material.dart';

class MyColumn extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
         crossAxisAlignment: CrossAxisAlignment.center,
          children: [
           Container(
            width: 100,
            height: 100,
            color: Colors.teal,
           ),
           SizedBox(
            height:15
           ),
                  Container(
            width: 100,
            height: 100,
            color: Colors.greenAccent,
           ),
              SizedBox(
            height:15
           ),
                  Container(
            width: 100,
            height: 100,
            color: Colors.lightGreen,
           ),
              SizedBox(
            height:15
           ),
                  Container(
            width: 100,
            height: 100,
            color: Colors.green,
           ),
              SizedBox(
            height:15
           ),
                  Container(
            width: 100,
            height: 100,
            color: Colors.lightGreenAccent,
           ),
           SizedBox(
            height:15
           ),
                      Container(
            width: 100,
            height: 100,
            color: Colors.teal,
           ),
          ],
        ),
      ),
    );
  }
}