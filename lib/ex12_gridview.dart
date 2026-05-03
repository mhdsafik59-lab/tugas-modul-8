import 'package:flutter/material.dart';

class Ex12GridView extends StatelessWidget {
  const Ex12GridView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> data = [
      "A", "B", "C", "D", "E", "F"
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("GridView")),
      body: GridView.count(
        crossAxisCount: 2,
        children: data.map((item) {
          return Card(
            child: Center(child: Text(item)),
          );
        }).toList(),
      ),
    );
  }
}