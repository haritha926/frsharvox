import 'package:flutter/material.dart';

class WifiPage extends StatelessWidget {
  const WifiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("Wi-Fi"), backgroundColor: Colors.green),
      body: const Center(
        child: Text("Wi-Fi Page", style: TextStyle(color: Colors.green, fontSize: 20)),
      ),
    );
  }
}
