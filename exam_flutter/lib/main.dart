import 'package:exam_flutter/auth.dart';
import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}
class MyApp extends StatelessWidget {
   MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor:  Color(0xFF0B1E2D),
        primarySwatch: Colors.orange,
      ),
      home: Scaffold(
        body: LoginPage(), 
      ),
    );
  }
}