import 'package:flutter/material.dart';
import 'package:flutter_application_1/homepage.dart';

void main() {
  runApp(const JanaApp());
}

class JanaApp extends StatelessWidget {
  const JanaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
              seedColor: const Color.fromARGB(255, 254, 66, 163)),
          primaryColor: Colors.black,
        ),
        home: const HomePage());
  }
}
