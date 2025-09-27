import 'package:flutter/material.dart';

class SharePage extends StatelessWidget {
  const SharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("Share"), backgroundColor: Colors.green),
      body: const Center(
        child: Text("Share Page", style: TextStyle(color: Colors.green, fontSize: 20)),
      ),
    );
  }
}
