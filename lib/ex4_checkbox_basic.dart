import 'package:flutter/material.dart';

class Ex4CheckboxBasic extends StatefulWidget {
  const Ex4CheckboxBasic({super.key});

  @override
  State<Ex4CheckboxBasic> createState() => _State();
}

class _State extends State<Ex4CheckboxBasic> {
  bool v1 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Checkbox Basic")),
      body: CheckboxListTile(
        value: v1,
        title: const Text("Python"),
        onChanged: (val) {
          setState(() {
            v1 = val!;
          });
        },
      ),
    );
  }
}