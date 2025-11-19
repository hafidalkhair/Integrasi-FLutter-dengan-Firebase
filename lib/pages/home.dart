import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../pages/login.dart';
import 'package:api_integration/pages/firestore_crud.dart';


class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  FirebaseAuth auth = FirebaseAuth.instance;
  void logout() async {
    try {
      await auth.signOut();
      // Perbaikan: Menambahkan pengecekan 'mounted'
      if (!context.mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => Login()),
        (value) => false,
      );
    } catch (e) {
      // Perbaikan: Menambahkan pengecekan 'mounted'
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Welcome to home'),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                logout();
              },
              child: Text('Logout'),
            ),

            SizedBox(height: 15), // Menambahkan jarak
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FirestoreCrud()),
                );
              },
              child: Text('Firestore'),
            ),
            
          ],
        ),
      ),
    );
  }
}