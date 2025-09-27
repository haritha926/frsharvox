import 'package:flutter/material.dart';

class FamilyPage extends StatelessWidget {
  const FamilyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("Family"), backgroundColor: Colors.green),
      body: const Center(
        child: Text("Family Page", style: TextStyle(color: Colors.green, fontSize: 20)),
      ),
    );
  }
}
