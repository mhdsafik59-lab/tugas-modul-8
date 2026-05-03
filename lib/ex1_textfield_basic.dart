import 'package:flutter/material.dart';

class Ex1TextFieldBasic extends StatelessWidget {
  const Ex1TextFieldBasic({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("TextField Basic")),
      body: const Padding(
        padding: EdgeInsets.all(8),
        child: TextField(),
      ),
    );
  }
}