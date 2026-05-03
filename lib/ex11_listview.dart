import 'package:flutter/material.dart';

class Ex11ListView extends StatelessWidget {
  const Ex11ListView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> data = [
      "Apple",
      "Banana",
      "Mango",
      "Orange"
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("ListView")),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(data[index]),
          );
        },
      ),
    );
  }
}