import 'package:flutter/material.dart';

class QRCodePage extends StatelessWidget {
  const QRCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("QR Code"), backgroundColor: Colors.green),
      body: const Center(
        child: Text("QR Code Page", style: TextStyle(color: Colors.green, fontSize: 20)),
      ),
    );
  }
}
