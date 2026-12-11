import 'package:flutter/material.dart';

class MyRow extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
                width: 100,
                height: 100,
                color: Colors.teal,
               ),
               SizedBox(
                width:15
               ),
                      Container(
                width: 100,
                height: 100,
                color: Colors.greenAccent,
               ),
                  SizedBox(
                width:15
               ),
                      Container(
                width: 100,
                height: 100,
                color: Colors.lightGreen,
               ),
                  SizedBox(
                width:15
               ),
                      Container(
                width: 100,
                height: 100,
                color: Colors.green,
               ),
                  SizedBox(
                width:15
               ),
                      Container(
                width: 100,
                height: 100,
                color: Colors.lightGreenAccent,
               ),
               SizedBox(
                width:15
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