import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: IconButton(onPressed: () {}, 
      style: IconButton.styleFrom(foregroundColor: Colors.white, backgroundColor: Colors.teal),
      icon: Icon(Icons.logout)),
    );

    // TextButton(onPressed: (){}, child: Text("Click here"));

    // Center(
    //   child: Container(
    //     width: 200,
    //     height: 40,
    //     child: ElevatedButton(
    //       onPressed: () {
    //         print("On Pressed......")
    //       },
    //       style: ElevatedButton.styleFrom(
    //         backgroundColor: Colors.teal,
    //         foregroundColor: Colors.white,
    //       ),
    //     child: Text("Explore More"),
    //     ),
    //   ),
    // );
  }
}
