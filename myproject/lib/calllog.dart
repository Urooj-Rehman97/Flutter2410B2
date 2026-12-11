import 'package:flutter/material.dart';

class CallLog extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Recents", style: TextStyle(color: Colors.black, fontSize: 28, fontWeight: FontWeight.bold),),

      ),
      body: ListView(
        children: [
          ListTile(
            title: Text("Mama"),
            subtitle: Row(
              children: [
                Icon(Icons.call_received, size: 18, color: Colors.red,),
                Text("Mobile", style: TextStyle(fontSize: 12),)
              ],
            ),
            leading: CircleAvatar(child: Text("M"),),
            trailing: Icon(Icons.info_outline, size: 18,)
            ),
             ListTile(
            title: Text("Faran"),
            subtitle: Row(
              children: [
                Icon(Icons.call_made, size: 18, color: Colors.green,),
                Text("Mobile", style: TextStyle(fontSize: 12),)
              ],
            ),
            leading: CircleAvatar(child: Text("F"),),
            trailing: Icon(Icons.info_outline, size: 18)
            ),
          
        ]
      ),
    );
  }
}