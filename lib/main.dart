import 'package:flutter/material.dart';
import 'login_page.dart';
import 'home.dart';
import 'details.dart';
// 👈 apni file ka sahi path likho

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(), // 👈 Ab Flutter ko LoginPage milega
    );
  }
}
