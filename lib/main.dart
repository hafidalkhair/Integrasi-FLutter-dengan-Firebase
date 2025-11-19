import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart'; 
import 'package:flutter/material.dart';
import 'package:api_integration/firebase_options.dart';
import 'package:api_integration/pages/splash_screen.dart';
import '../utils/notification_helper.dart';

Future<void> _backgroundMessageHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  NotificationHelper.show(message);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // --- KODE YANG ANDA PERINTAHKAN ---
  NotificationHelper.initialize();
  FirebaseMessaging.instance.requestPermission();
  FirebaseMessaging.instance.subscribeToTopic('test');
  
  FirebaseMessaging.onMessage.listen((message) {
    NotificationHelper.show(message);
  });
  
  FirebaseMessaging.onBackgroundMessage(_backgroundMessageHandler);
  // --- BATAS KODE ---

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}