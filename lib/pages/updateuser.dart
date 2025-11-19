import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Updateuser extends StatefulWidget {
  final Map<String, dynamic> user;
  const Updateuser({super.key, required this.user});
  @override
  State<Updateuser> createState() => _UpdateuserState();
}

class _UpdateuserState extends State<Updateuser> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  final dbReferences = FirebaseFirestore.instance.collection("users");
  @override
  void initState() {
    name.text = widget.user['name'];
    email.text = widget.user['email'];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Update')),
      body: ListView(
        padding: EdgeInsets.all(15),
        children: [
          TextFormField(
            controller: name,
            decoration: InputDecoration(hintText: 'Nama'),
          ),
          SizedBox(height: 15),
          TextFormField(
            controller: email,
            decoration: InputDecoration(hintText: 'Email'),
          ),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () async {
              await dbReferences.doc(widget.user['id']).update({
                'name': name.text,
                'email': email.text,
              });
              Navigator.pop(context);
            },
            child: Text('Update'),
          ),
        ],
      ),
    );
  }
}
