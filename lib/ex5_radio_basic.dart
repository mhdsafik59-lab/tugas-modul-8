import 'package:flutter/material.dart';

class Ex5RadioBasic extends StatefulWidget {
  const Ex5RadioBasic({super.key});

  @override
  State<Ex5RadioBasic> createState() => _State();
}

class _State extends State<Ex5RadioBasic> {
  int selected = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Radio Basic")),
      body: Column(
        children: [
          RadioListTile(
            value: 0,
            groupValue: selected,
            title: const Text("Laki-laki"),
            onChanged: (val) {
              setState(() {
                selected = val!;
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
              });
            },
          ),
        ],
      ),
    );
  }
}