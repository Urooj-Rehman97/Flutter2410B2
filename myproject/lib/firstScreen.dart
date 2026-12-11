import 'package:flutter/material.dart';

class FirstScreen extends StatelessWidget {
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

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Welcome to our first App",
              style: TextStyle(
                color: Colors.teal,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
              ),
              child: Text("Explore"),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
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
