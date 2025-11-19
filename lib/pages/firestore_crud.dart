import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../pages/adduser.dart';
import '../pages/updateuser.dart';

class FirestoreCrud extends StatefulWidget {
  const FirestoreCrud({super.key});
  @override
  State<FirestoreCrud> createState() => _FirestoreCrudState();
}

class _FirestoreCrudState extends State<FirestoreCrud> {
  final dbRef = FirebaseFirestore.instance.collection('users');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Database Firestore")),
      body: StreamBuilder(
        stream: dbRef.orderBy('name', descending: false).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.data != null) {
            List<Map<String, dynamic>> users = [];
            for (var doc in snapshot.data!.docs) {
              users.add(doc.data());
            }
            return ListView(
              children: [
                for (var user in users)
                  ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Updateuser(user: user),
                        ),
                      );
                    },
                    title: Text(user['name']),
                    subtitle: Text(user['email']),
                    trailing: IconButton(
                      onPressed: () async {
                        await dbRef.doc(user['id']).delete();
                      },
                      icon: Icon(Icons.delete),
                    ),
                  ),
              ],
            );
          }
          return SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Adduser()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
