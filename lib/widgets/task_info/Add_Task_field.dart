import 'package:flutter/material.dart';
import 'package:to_do/widgets/add_delete_task/save_delete.dart';
import 'package:to_do/widgets/task_info/task_text.dart';
import 'package:to_do/widgets/task_info/text_field.dart';
import 'package:to_do/widgets/time_date/time_date_widgets.dart';

class AddTaskField extends StatelessWidget {
  const AddTaskField({
    super.key,
    required this.titleController,
    required this.descriptionController,
    required this.onDatepicked,
    required this.onTimepicked,
    required this.onPressed,
    required this.selectedTime,
    required this.selectedDate,
  });
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final VoidCallback onDatepicked;
  final VoidCallback onTimepicked;
  final VoidCallback onPressed;
  final DateTime selectedTime;
  final DateTime selectedDate;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          const SizedBox(height: 10),
          const SizedBox(height: 10),
          const Align(alignment: Alignment.topLeft, child: FirstText()),
          TaskTextField(
            controller: titleController,
            maxLines: 8,
            minLines: 4,
            maxLength: 25,
          ),
          Divider(color: isDark ? Colors.grey[600] : Colors.grey[300]),
          const SizedBox(height: 10),
          const Align(alignment: Alignment.topLeft, child: SecText()),
          TaskTextField(
            controller: descriptionController,
            maxLength: 100,
            maxLines: 6,
            minLines: 3,
          ),

          TimeWidget(time: selectedTime, Timepicked: onTimepicked),
          const SizedBox(height: 20),
          DateWidget(date: selectedDate, Datepicked: onDatepicked),
          const SizedBox(height: 120),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const CancelTaskButton(),
              SaveTaskButton(OnPressed: onPressed),
            ],
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
