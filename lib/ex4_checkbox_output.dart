import 'package:flutter/material.dart';

class Ex4CheckboxOutput extends StatefulWidget {
  const Ex4CheckboxOutput({super.key});

  @override
  State<Ex4CheckboxOutput> createState() => _State();
}

class _State extends State<Ex4CheckboxOutput> {
  bool v1 = false, v2 = false, v3 = false, v4 = false;
  List<String> list = [];

  void update(bool val, String text) {
    val ? list.add(text) : list.remove(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Checkbox Output")),
      body: Column(
        children: [
          CheckboxListTile(
            value: v1,
            title: const Text("Python"),
            onChanged: (val) {
              setState(() {
                v1 = val!;
                update(v1, "Python");
              });
            },
          ),
          CheckboxListTile(
            value: v2,
            title: const Text("Javascript"),
            onChanged: (val) {
              setState(() {
                v2 = val!;
                update(v2, "Javascript");
              });
            },
          ),
          Text("Data: ${list.join(", ")}")
        ],
      ),
    );
  }
}