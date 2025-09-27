import 'package:flutter/material.dart';

class NFCPage extends StatelessWidget {
  const NFCPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("NFC"), backgroundColor: Colors.green),
      body: const Center(
        child: Text("NFC Page", style: TextStyle(color: Colors.green, fontSize: 20)),
      ),
    );
  }
}
