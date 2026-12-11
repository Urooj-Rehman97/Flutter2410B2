import 'package:flutter/material.dart';

class MyAppBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Flutter App"),
        backgroundColor: Colors.teal,
        centerTitle: true,
        foregroundColor: Colors.white,
        // leading: Icon(Icons.menu),    //leading is used for left side icon in appbar
        actions: [
          //actions is used for right side icon in app bar
          Icon(Icons.search),
        ],
      ),
      drawer: Drawer(
        child: UserAccountsDrawerHeader(
          accountName: Text("Urooj Rehman"),
          accountEmail: Text("urooj@gmail.com"),
          currentAccountPicture: CircleAvatar(
            backgroundColor: Colors.white,
            foregroundColor: Colors.teal,
            child: Text("U"),
          ),
          decoration: BoxDecoration(color: Colors.teal),
        ),
      ),
    );
  }
}
