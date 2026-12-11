import 'package:flutter/material.dart';

class MyCallLog extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    const names = [
      "Syed Muhammad Omer",
      "Muhammad Usama",
      "Ahmed Raza",
      "Rohail Ahmed",
      "Fidyan",
      "Aliyaan",
      "Atiq ullah",
      "Muhammad Owais",
      "Muhammad Hamza",
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Recents",
          style: TextStyle(
            color: Colors.black,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(child: Text(names[index][0])),
            title: Text(names[index]),
            subtitle: Row(
              children: [
                Icon(Icons.call_received, size: 18, color: Colors.red),
                Text("Mobile", style: TextStyle(fontSize: 12)),
              ],
            ),
            trailing: Icon(Icons.info_outline, size: 18),
          );
        },
        itemCount: names.length,
      ),
    );
  }
}
