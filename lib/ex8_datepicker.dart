import 'package:flutter/material.dart';

class Ex8DatePicker extends StatefulWidget {
  const Ex8DatePicker({super.key});

  @override
  State<Ex8DatePicker> createState() => _State();
}

class _State extends State<Ex8DatePicker> {
  DateTime? selectedDate;

  Future<void> pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Date Picker")),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: pickDate,
            child: const Text("Pilih Tanggal"),
          ),
          Text(
            selectedDate == null
                ? "Belum pilih tanggal"
                : selectedDate.toString(),
          )
        ],
      ),
    );
  }
}