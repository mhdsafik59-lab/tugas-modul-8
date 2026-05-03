import 'package:flutter/material.dart';

class Ex6Switch extends StatefulWidget {
  const Ex6Switch({super.key});

  @override
  State<Ex6Switch> createState() => _State();
}

class _State extends State<Ex6Switch> {
  List<bool> values = [false, false, false];
  List<String> title = ['Data Seluler', 'Mode Pesawat', 'WiFi'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Switch")),
      body: ListView.builder(
        itemCount: title.length,
        itemBuilder: (context, i) {
          return SwitchListTile(
            value: values[i],
            title: Text(title[i]),
            onChanged: (val) {
              setState(() {
                values[i] = val;
              });
            },
          );
        },
      ),
    );
  }
}