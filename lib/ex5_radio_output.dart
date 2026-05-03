import 'package:flutter/material.dart';

class Ex5RadioOutput extends StatefulWidget {
  const Ex5RadioOutput({super.key});

  @override
  State<Ex5RadioOutput> createState() => _State();
}

class _State extends State<Ex5RadioOutput> {
  int selected = -1;
  String gender = "-";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Radio Output")),
      body: Column(
        children: [
          RadioListTile(
            value: 0,
            groupValue: selected,
            title: const Text("Laki-laki"),
            onChanged: (val) {
              setState(() {
                selected = val!;
                gender = "Laki-laki";
              });
            },
          ),
          RadioListTile(
            value: 1,
            groupValue: selected,
            title: const Text("Perempuan"),
            onChanged: (val) {
              setState(() {
                selected = val!;
                gender = "Perempuan";
              });
            },
          ),
          Text("Anda memilih: $gender")
        ],
      ),
    );
  }
}