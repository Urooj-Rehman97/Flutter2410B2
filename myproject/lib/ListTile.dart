import 'package:flutter/material.dart';

class MyListTile extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          ListTile(
        title: Text("Muhammad Faizan"),
        subtitle: Text("Mobile"),
        leading: CircleAvatar(child: Text("M"),),
        trailing: Icon(Icons.call_end),
      ),
        ],
      )
    );
  }
}