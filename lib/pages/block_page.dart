import 'package:flutter/material.dart';

class BlockPage extends StatelessWidget {
  const BlockPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("Block"), backgroundColor: Colors.green),
      body: const Center(
        child: Text("Block Page", style: TextStyle(color: Colors.green, fontSize: 20)),
      ),
    );
  }
}
