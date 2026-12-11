import 'package:flutter/material.dart';

class Mycontainer extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        // padding: EdgeInsets.only(left: 50),
        height: 200,
        width: 200,
        color: Colors.blueGrey,
        // child: Center(
        //   child: Text(
        //     "Hello World",
        //     style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        //   ),
        // ),
        child: Text(
          "Hello World",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, ),
          
        ),
      ),
    );
  }
}
