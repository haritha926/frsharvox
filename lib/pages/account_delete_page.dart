import 'package:flutter/material.dart';

class AccountDeletePage extends StatelessWidget {
  const AccountDeletePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("Delete Account"), backgroundColor: Colors.green),
      body: const Center(
        child: Text("Account Delete Page", style: TextStyle(color: Colors.green, fontSize: 20)),
      ),
    );
  }
}
