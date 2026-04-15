import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do/l10n/app_localizations.dart';
import 'package:to_do/models/task.dart';
import 'package:to_do/providers/category_provider.dart';
import 'package:to_do/providers/task_provider.dart';
import 'package:to_do/services/notification_service.dart';
import 'package:to_do/widgets/add_delete_task/save_delete.dart';
import 'package:to_do/widgets/category_picker.dart';
import 'package:to_do/widgets/priority_picker.dart';
import 'package:to_do/widgets/recurrence_picker.dart';

import 'package:to_do/widgets/subtasks_list.dart';
import 'package:to_do/widgets/task_info/task_text.dart';
import 'package:to_do/widgets/task_info/text_field.dart';
import 'package:to_do/widgets/time_date/time_date_widgets.dart';
import 'package:to_do/widgets/warning.dart';
import 'package:to_do/widgets/reminder_picker.dart';

class AddTasksButton extends StatefulWidget {
  const AddTasksButton({super.key});

  @override
  State<AddTasksButton> createState() => _AddTasksButtonState();
}

class _AddTasksButtonState extends State<AddTasksButton> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  DateTime? selectedTime;
  DateTime? selectedDate;
  List<SubTask> subtasks = [];
  RecurrenceType recurrenceType = RecurrenceType.none;
  Duration? reminderOffset;
  TaskPriority selectedPriority = TaskPriority.medium;
  String? selectedCategoryId;

  void _AddTask() async {
    final l10n = AppLocalizations.of(context)!;

    if (titleController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        selectedTime == null ||
        selectedDate == null) {
      emptyFieldsWarning(context);
      return;
    }

    final newTask = Task.create(
      title: titleController.text,
      description: descriptionController.text,
      time: selectedTime,
      date: selectedDate,
      done: false,
      subtasks: subtasks,
      recurrenceType: recurrenceType,
      reminderEnabled: reminderOffset != null,
      reminderOffset: reminderOffset,
      priority: selectedPriority,
      categoryId: selectedCategoryId,
    );

    // Schedule notification if reminder is enabled
    if (reminderOffset != null &&
        selectedDate != null &&
        selectedTime != null) {
      final taskDateTime = DateTime(
        selectedDate!.year,
        selectedDate!.month,
        selectedDate!.day,
        selectedTime!.hour,
        selectedTime!.minute,
      );

      final now = DateTime.now();
      final scheduledDateTime = taskDateTime.subtract(reminderOffset!);
      final timeUntilNotification = scheduledDateTime.difference(now);

      if (taskDateTime.isAfter(now)) {
        if (timeUntilNotification.inMinutes <= 0 &&
            taskDateTime.difference(now).inMinutes > 0) {
          // Notification time has passed (or is now), but task is still in future
          // Show immediate notification if it's reasonable (e.g. within last 5 mins window)
          // Or just show it now as "Task starting in X mins"
          final minutesLeft = taskDateTime.difference(now).inMinutes;
          await NotificationService().showInstantNotification(
            id: newTask.id.hashCode,
            title: l10n.notificationTitleSoon,
            body: l10n.notificationBodySoon(newTask.title, minutesLeft),
            payload: newTask.id,
          );
        } else if (timeUntilNotification.inMinutes > 0) {
          await NotificationService().scheduleTaskReminder(
            id: newTask.id.hashCode,
            taskId: newTask.id,
            title: l10n.notificationTitle,
            body: l10n.notificationBody(newTask.title),
            scheduledTime: scheduledDateTime,
          );
        }
      }
    }

    await context.read<TaskProvider>().addTask(newTask);
    titleController.clear();
    descriptionController.clear();
    Navigator.pop(context);
  }

  void _pickDate() async {
    final colorScheme = Theme.of(context).colorScheme;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? today,
      firstDate: today, // Cannot select dates before today
      lastDate: DateTime(2100),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(colorScheme: colorScheme),
        child: child ?? Container(),
      ),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
        // If date is today and time is in the past, reset time
        if (_isToday(picked) && selectedTime != null) {
          final selectedDateTime = DateTime(
            picked.year,
            picked.month,
            picked.day,
            selectedTime!.hour,
            selectedTime!.minute,
          );
          if (selectedDateTime.isBefore(now)) {
            selectedTime = null; // Reset time if it's in the past
          }
        }
      });
    }
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  void _pickTime() async {
    final colorScheme = Theme.of(context).colorScheme;
    final now = DateTime.now();

    // Determine initial time
    TimeOfDay initialTime;
    if (selectedTime != null) {
      initialTime = TimeOfDay(
        hour: selectedTime!.hour,
        minute: selectedTime!.minute,
      );
    } else {
      // Round up to next 5 minutes
      final minutes = ((now.minute / 5).ceil() * 5) % 60;
      final addHour = now.minute > 55 ? 1 : 0;
      initialTime = TimeOfDay(hour: now.hour + addHour, minute: minutes);
    }

    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(colorScheme: colorScheme),
        child: child ?? Container(),
      ),
    );

    if (picked != null) {
      // Get the date to check against (normalize to date only)
      final currentNow = DateTime.now();
      final today = DateTime(currentNow.year, currentNow.month, currentNow.day);
      final checkDate = selectedDate ?? today;
      final normalizedCheckDate = DateTime(
        checkDate.year,
        checkDate.month,
        checkDate.day,
      );

      final pickedDateTime = DateTime(
        normalizedCheckDate.year,
        normalizedCheckDate.month,
        normalizedCheckDate.day,
        picked.hour,
        picked.minute,
      );

      // Only validate if date is today
      final isToday = normalizedCheckDate.isAtSameMomentAs(today);
      if (isToday && pickedDateTime.isBefore(currentNow)) {
        // Show warning that time is in the past
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context)?.cannotSelectPastTime ??
                    'Cannot select a time in the past',
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: Colors.orange,
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 2),
            ),
          );
        }
        return;
      }

      setState(() {
        selectedTime = pickedDateTime;
      });
    }
  }

  void _addSubtask(String title) {
    setState(() {
      subtasks.add(SubTask.create(title: title));
    });
  }

  void _toggleSubtask(SubTask subtask) {
    setState(() {
      subtask.done = !subtask.done;
    });
  }

  void _deleteSubtask(SubTask subtask) {
    setState(() {
      subtasks.removeWhere((s) => s.id == subtask.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios, size: 40),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        children: [
          const AddText(),
          const SizedBox(height: 20),

          // Title
          const Align(alignment: Alignment.topLeft, child: FirstText()),
          TaskTextField(
            controller: titleController,
            maxLines: 8,
            minLines: 3,
            maxLength: 25,
          ),
          Divider(color: isDark ? Colors.grey[700] : Colors.grey[300]),
          const SizedBox(height: 10),

          // Description
          const Align(alignment: Alignment.topLeft, child: SecText()),
          TaskTextField(
            controller: descriptionController,
            maxLength: 100,
            maxLines: 4,
            minLines: 2,
          ),
          Divider(color: isDark ? Colors.grey[700] : Colors.grey[300]),
          const SizedBox(height: 15),

          // Subtasks Section
          SubtasksList(
            subtasks: subtasks,
            onToggle: _toggleSubtask,
            onDelete: _deleteSubtask,
            onAdd: _addSubtask,
          ),

          const SizedBox(height: 20),
          Divider(color: isDark ? Colors.grey[700] : Colors.grey[300]),
          const SizedBox(height: 15),

          // Time & Date
          TimeWidget(
            time: selectedTime ?? DateTime.now(),
            Timepicked: _pickTime,
          ),
          const SizedBox(height: 20),
          DateWidget(
            date: selectedDate ?? DateTime.now(),
            Datepicked: _pickDate,
          ),
          const SizedBox(height: 20),

          // Recurrence Section
          RecurrencePicker(
            selectedType: recurrenceType,
            onChanged: (type) {
              setState(() {
                recurrenceType = type;
              });
            },
          ),
          const SizedBox(height: 20),

          // Reminder Section
          ReminderPicker(
            reminderOffset: reminderOffset,
            onChanged: (value) {
              setState(() {
                reminderOffset = value;
              });
            },
          ),
          const SizedBox(height: 20),

          // Priority Section
          PriorityPicker(
            selectedPriority: selectedPriority,
            onChanged: (priority) {
              setState(() {
                selectedPriority = priority;
              });
            },
          ),
          const SizedBox(height: 20),

          // Category Section
          Consumer<CategoryProvider>(
            builder: (context, categoryProvider, child) {
              return CategoryPicker(
                categories: categoryProvider.categories,
                selectedCategoryId: selectedCategoryId,
                onCategorySelected: (categoryId) {
                  setState(() {
                    selectedCategoryId = categoryId;
                  });
                },
              );
            },
          ),
          const SizedBox(height: 40),

          // Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const CancelTaskButton(),
              SaveTaskButton(OnPressed: _AddTask),
            ],
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
