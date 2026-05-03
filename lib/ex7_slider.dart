import 'package:flutter/material.dart';

class Ex7Slider extends StatefulWidget {
  const Ex7Slider({super.key});

  @override
  State<Ex7Slider> createState() => _State();
}

class _State extends State<Ex7Slider> {
  double value = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Slider")),
      body: Column(
        children: [
          Text("Nilai: ${value.round()}"),
          Slider(
            min: 0,
            max: 100,
            value: value,
            onChanged: (val) {
              setState(() {
                value = val;
              });
            },
          )
        ],
      ),
    );
  }
}