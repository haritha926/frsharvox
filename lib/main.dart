import 'package:flutter/material.dart';
import 'homepage.dart';

void main() {
  runApp(const FrsharVoxApp());
}

class FrsharVoxApp extends StatelessWidget {
  const FrsharVoxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Frshar Vox',
      home: ChatHomePage(),
    );
  }
}
