import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:my_first_app/pages/signup.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDPXoxDlK7h3lqUZbceg7KO-d3bBZ3p2Es",
      authDomain: "newsapi-42403.firebaseapp.com",
      projectId: "newsapi-42403",
      storageBucket: "newsapi-42403.firebasestorage.app",
      messagingSenderId: "976689391722",
      appId: "1:976689391722:web:49ad35b16de0e241e68213",
      measurementId: "G-RLJLQ8LDST",
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(),
      home: Signup(),
    );
  }
}
