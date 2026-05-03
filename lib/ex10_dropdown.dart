import 'package:flutter/material.dart';

class Ex10Dropdown extends StatefulWidget {
  const Ex10Dropdown({super.key});

  @override
  State<Ex10Dropdown> createState() => _State();
}

class _State extends State<Ex10Dropdown> {
  String? selected;

  final List<String> items = [
    "Python",
    "Java",
    "PHP",
    "Javascript"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dropdown")),
      body: DropdownButton<String>(
        hint: const Text("Pilih Bahasa"),
        value: selected,
        items: items.map((item) {
          return DropdownMenuItem(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: (value) {
          setState(() {
            selected = value;
          });
        },
      ),
    );
  }
}