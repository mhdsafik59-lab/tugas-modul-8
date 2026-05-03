import 'package:flutter/material.dart';

class Ex3TextFieldDecoration extends StatelessWidget {
  const Ex3TextFieldDecoration({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("TextField Decoration")),
      body: const Padding(
        padding: EdgeInsets.all(8),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Inputkan nama Anda',
            labelText: 'Nama Anda',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.person),
          ),
        ),
      ),
    );
  }
}