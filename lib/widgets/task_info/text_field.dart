import 'package:flutter/material.dart';

class TaskTextField extends StatelessWidget {
  const TaskTextField({
    super.key,
    required this.maxLines,
    required this.minLines,
    required this.maxLength,
    required this.controller,
  });
  final int maxLines;
  final int minLines;
  final int maxLength;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return TextFormField(
      controller: controller,
      maxLength: maxLength,
      maxLines: maxLines,
      minLines: minLines,
      cursorColor: colorScheme.primary,
      style: TextStyle(
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.white
            : Colors.black,
      ),
      decoration: const InputDecoration(border: InputBorder.none),
    );
  }
}
