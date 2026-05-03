import 'package:flutter/material.dart';

class Ex13Dialog extends StatelessWidget {
  const Ex13Dialog({super.key});

  void show(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => const AlertDialog(
        title: Text("Dialog"),
        content: Text("Ini adalah dialog"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dialog")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => show(context),
          child: const Text("Tampilkan Dialog"),
        ),
      ),
    );
  }
}