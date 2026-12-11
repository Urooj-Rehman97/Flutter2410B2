import 'package:flutter/material.dart';
import 'package:myproject/CardGrid.dart';
import 'package:myproject/ListTile.dart';
import 'package:myproject/appbar.dart';
import 'package:myproject/bottomNavBar.dart';
import 'package:myproject/button.dart';
import 'package:myproject/calllog.dart';
import 'package:myproject/card.dart';
import 'package:myproject/column.dart';
import 'package:myproject/container.dart';
import 'package:myproject/dynamicCallLog.dart';
import 'package:myproject/firstScreen.dart';
import 'package:myproject/gridView.dart';
import 'package:myproject/image.dart';
import 'package:myproject/row.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: Scaffold(
        // body: Text("This is our First Lecture...",style: TextStyle(color: Colors.teal[300],)),
        //Text Widget or Center Widget
          // body: Center(
          //   child: Text(
          //   "This is our First Lecture...",
          //   style: TextStyle(
          //     color: Color(0XFF6F4E37),
          //     fontSize: 20,
          //     fontWeight: FontWeight.bold,
          //   ),
          // ),
          // )
          // body: Mycontainer(),
          // body: MyButton(),
          // body: MyImage(),
          // body: MyColumn(),
          // body: MyRow(),
          // body: MyCard(),

      // ),
      // home: MyAppBar(),
      // home: BottomNavBar(),
      // home: FirstScreen()
      // home: MyListTile(),
      // home: CallLog(),
      // home: MyCallLog(),
      // home: MyGrid(),
      home: CardGrid(),

    ),
  );
}
