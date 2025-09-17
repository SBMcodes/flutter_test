import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:test_2/firebase_app/add_new_task.dart';
import 'package:test_2/firebase_app/home_page.dart';
import 'package:test_2/firebase_app/login_page.dart';

class MyFirebaseApp extends StatefulWidget {
  const MyFirebaseApp({super.key});

  @override
  State<MyFirebaseApp> createState() => _MyFirebaseAppState();
}

class _MyFirebaseAppState extends State<MyFirebaseApp> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance
          .authStateChanges(), // < idTokenChanges < userChanges
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        }
        if (asyncSnapshot.data != null) {
          return AddNewTask();
        }
        return LoginPage();
      },
    );
  }
}

// npm install -g firebase-tools
// firebase login
// dart pub global activate flutterfire_cli
// flutterfire configure --project=flutter-test-1790f
// dart pub add firebase_core, firebase_auth package, cloud_firestore
// initialize firebase in main.dart file
