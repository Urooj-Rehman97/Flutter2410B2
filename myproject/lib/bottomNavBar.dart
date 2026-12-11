import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
         type: BottomNavigationBarType.fixed,
        items:[
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
        BottomNavigationBarItem(icon: Icon(Icons.people), label: "Profile"),
      ],
      backgroundColor: Colors.teal,
      fixedColor: const Color.fromARGB(255, 187, 131, 47),
      unselectedItemColor: Colors.white,
      ),
      
    );
  }
}