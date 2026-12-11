import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class DisplayUsers extends StatefulWidget {
  const new({super.key});


  @override
  State<DisplayUsers> createState() => _DisplayUsersState();
}

class _DisplayUsersState extends State<DisplayUsers> {

  // Edit User
    void editUser(BuildContext context, String docId, String name, String email, String password, String location){
    TextEditingController nameController = TextEditingController(text: name);
    TextEditingController emailController = TextEditingController(text: email);
    TextEditingController pwdController = TextEditingController(text: password);
    TextEditingController locationController = TextEditingController(text: location);

    showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Text("Edit User"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "User Name"
              ),
            ),
                TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "User Email"
              ),
            ),
                TextField(
              controller: pwdController,
              decoration: InputDecoration(
                labelText: "User Password"
              ),
            ),
                TextField(
              controller: locationController,
              decoration: InputDecoration(
                labelText: "Location"
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text("Cancel")),
          ElevatedButton(onPressed: ()async{
            await FirebaseFirestore.instance.collection("Users").doc(docId).update({
              "UserName": nameController.text,
              "UserEmail": emailController.text,
              "UserPassword": pwdController.text,
              "Location": locationController.text,
            });
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User Updated Successfully")));
          }, child: Text("Update"))
        ],
      );
      
    });
  }

  //Delete User
  void deleteUser(BuildContext context, String docId){
    showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Text("Delete User"),
        content: Text("Are you sure you want to delete this user?"),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text("cancel")),
          ElevatedButton(onPressed: ()async{
            await FirebaseFirestore.instance.collection("Users").doc(docId).delete();
             Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User Deleted Successfully")));
          }, child: Text("Delete"))
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Details"), centerTitle: true),
      body: StreamBuilder<QuerySnapshot>(stream: FirebaseFirestore.instance.collection("Users").snapshots(),
       builder: (context, snapshot){
        if(snapshot.hasError) return Text("Error: ${snapshot.error}");
        if(snapshot.connectionState == ConnectionState.waiting){
          return Center(child: CircularProgressIndicator(),);
        }
        final dt = snapshot.data!.docs;
        return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(columns: [
          DataColumn(label: Text("UserName")),
          DataColumn(label: Text("UserEmail")),
          DataColumn(label: Text("Password")),
          DataColumn(label: Text("Location")),
          DataColumn(label: Text("Edit")),
          DataColumn(label: Text("Delete")),
        ], rows: dt.map((d){
          final name = d["UserName"];
          final email = d["UserEmail"];
          final password = d["UserPassword"];
          final location = d["Location"];
          return DataRow(cells: [
            DataCell(Text(name)),
            DataCell(Text(email)),
            DataCell(Text(password)),
            DataCell(Text(location)),
            DataCell(IconButton(onPressed: (){
              editUser(context, d.id, name, email, password, location);
            }, icon: Icon(Icons.edit))),
            DataCell(IconButton(onPressed: (){
              deleteUser(context, d.id);
            }, icon: Icon(Icons.delete)))
          ]);
        }).toList()
        ),
      );
       }),
    );
  }
}
