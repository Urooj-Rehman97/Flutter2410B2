import 'package:flutter/material.dart';

class MyGrid extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //GridView.count
        // body: GridView.count(crossAxisCount: 3,
        // mainAxisSpacing: 10,
        // crossAxisSpacing: 10,
        // children: [
        //  Container(
        //   width: 100,
        //   height: 100,
        //   color: Colors.teal,
        //  ),
        //         Container(
        //   width: 100,
        //   height: 100,
        //   color: Colors.lightBlueAccent,
        //  ),
        //         Container(
        //   width: 100,
        //   height: 100,
        //   color: Colors.green,
        //  ),
        //         Container(
        //   width: 100,
        //   height: 100,
        //   color: Colors.teal,
        //  ),
        //         Container(
        //   width: 100,
        //   height: 100,
        //   color: Colors.lightBlueAccent,
        //  ),
        //         Container(
        //   width: 100,
        //   height: 100,
        //   color: Colors.green,
        //  ),
        //         Container(
        //   width: 100,
        //   height: 100,
        //   color: Colors.teal,
        //  ),
        //         Container(
        //   width: 100,
        //   height: 100,
        //   color: Colors.lightBlueAccent,
        //  ),
        //         Container(
        //   width: 100,
        //   height: 100,
        //   color: Colors.green,
        //  ),

        // ],),
      
      //GridView.extent
      body: GridView.extent(maxCrossAxisExtent: 100,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
       children: [
         Container(
          width: 100,
          height: 100,
          color: Colors.teal,
         ),
                Container(
          width: 100,
          height: 100,
          color: Colors.lightBlueAccent,
         ),
                Container(
          width: 100,
          height: 100,
          color: Colors.green,
         ),
                Container(
          width: 100,
          height: 100,
          color: Colors.teal,
         ),
                Container(
          width: 100,
          height: 100,
          color: Colors.lightBlueAccent,
         ),
                Container(
          width: 100,
          height: 100,
          color: Colors.green,
         ),
                Container(
          width: 100,
          height: 100,
          color: Colors.teal,
         ),
                Container(
          width: 100,
          height: 100,
          color: Colors.lightBlueAccent,
         ),
                Container(
          width: 100,
          height: 100,
          color: Colors.green,
         ),

        ],
      ),
    );
  }
}