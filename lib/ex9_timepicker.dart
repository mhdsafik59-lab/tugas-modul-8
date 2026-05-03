import 'package:flutter/material.dart';

class Ex9TimePicker extends StatefulWidget {
  const Ex9TimePicker({super.key});

  @override
  State<Ex9TimePicker> createState() => _State();
}

class _State extends State<Ex9TimePicker> {
  TimeOfDay? selectedTime;

  Future<void> pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Time Picker")),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: pickTime,
            child: const Text("Pilih Waktu"),
          ),
          Text(
            selectedTime == null
                ? "Belum pilih waktu"
                : selectedTime!.format(context),
          )
        ],
      ),
    );
  }
}