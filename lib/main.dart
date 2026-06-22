import 'package:flutter/material.dart';
import 'screens/start_screen.dart';

void main() {
  runApp(ContextoApp());
}

class ContextoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contexto',
      theme: ThemeData(primarySwatch: Colors.teal, fontFamily: 'Arial'),
      home: StartScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
