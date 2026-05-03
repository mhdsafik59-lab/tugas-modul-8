import 'package:flutter/material.dart';

class Ex2TextFieldButton extends StatefulWidget {
  const Ex2TextFieldButton({super.key});

  @override
  State<Ex2TextFieldButton> createState() => _State();
}

class _State extends State<Ex2TextFieldButton> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("TextField + Button")),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            TextField(controller: controller),
            const SizedBox(height: 10),
            ElevatedButton(
              child: const Text("Submit"),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    content: Text("Hallo ${controller.text}"),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}