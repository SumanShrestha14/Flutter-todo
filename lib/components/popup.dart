import 'package:flutter/material.dart';
import 'package:todo/components/button.dart';

class Popup extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  const Popup({
    super.key,
    required this.controller,
    required this.onCancel,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow[300],
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: controller,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: "Add new task",
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Button(btnText: "Cancel", onPressed: onCancel),
              const SizedBox(width: 10),
              Button(btnText: "Save", onPressed: onSave),
            ],
          ),
        ],
      ),
    );
  }
}
