import 'package:flutter/material.dart';

class Ex14Font extends StatelessWidget {
  const Ex14Font({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Font")),
      body: const Center(
        child: Text(
          "Hello Flutter",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
      ),
    );
  }
}