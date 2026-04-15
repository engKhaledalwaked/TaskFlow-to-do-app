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

class UpdateTaskScreen extends StatefulWidget {
  const UpdateTaskScreen({super.key, required this.task});
  final Task task;

  @override
  State<UpdateTaskScreen> createState() => _UpdateTaskScreenState();
}

class _UpdateTaskScreenState extends State<UpdateTaskScreen> {
  late TextEditingController titleController = TextEditingController();
  late TextEditingController descriptionController = TextEditingController();
  DateTime? selectedDate;
  DateTime? selectedTime;
  late List<SubTask> subtasks;
  late RecurrenceType recurrenceType;
  Duration? reminderOffset;
  late TaskPriority selectedPriority;
  String? selectedCategoryId;

  void _pickDate() async {
    final colorScheme = Theme.of(context).colorScheme;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // If selectedDate is in the past, use today as initial date
    DateTime initialDate = today;
    if (selectedDate != null && !selectedDate!.isBefore(today)) {
      initialDate = selectedDate!;
    }

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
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

  void _deleteTask() async {
    await context.read<TaskProvider>().deleteTask(widget.task.id);
    Navigator.pop(context);
  }

  void _updateTask() async {
    final l10n = AppLocalizations.of(context)!;

    if (titleController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        selectedTime == null ||
        selectedDate == null) {
      noThingChangedWarning(context);
      return;
    }
    final updatedTask = Task(
      id: widget.task.id,
      title: titleController.text,
      description: descriptionController.text,
      time: selectedTime ?? DateTime.now(),
      date: selectedDate ?? DateTime.now(),
      done: widget.task.done,
      subtasks: subtasks,
      recurrenceType: recurrenceType,
      reminderEnabled: reminderOffset != null,
      reminderOffset: reminderOffset,
      priority: selectedPriority,
      categoryId: selectedCategoryId,
    );

    // Cancel existing notification and schedule new one if enabled
    await NotificationService().cancelNotification(widget.task.id.hashCode);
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
          // Show immediate notification if relevant
          final minutesLeft = taskDateTime.difference(now).inMinutes;
          await NotificationService().showInstantNotification(
            id: updatedTask.id.hashCode,
            title: l10n.notificationTitleSoon,
            body: l10n.notificationBodySoon(updatedTask.title, minutesLeft),
            payload: updatedTask.id,
          );
        } else if (timeUntilNotification.inMinutes > 0) {
          await NotificationService().scheduleTaskReminder(
            id: updatedTask.id.hashCode,
            taskId: updatedTask.id,
            title: l10n.notificationTitle,
            body: l10n.notificationBody(updatedTask.title),
            scheduledTime: scheduledDateTime,
          );
        }
      }
    }
    await context.read<TaskProvider>().updateTask(updatedTask);
    titleController.clear();
    descriptionController.clear();
    Navigator.pop(context);
  }

  void _addSubtask(String title) async {
    setState(() {
      subtasks.add(SubTask.create(title: title));
    });
    // Save immediately to Hive
    widget.task.subtasks = subtasks;
    await context.read<TaskProvider>().updateTask(widget.task);
  }

  void _toggleSubtask(SubTask subtask) async {
    setState(() {
      subtask.done = !subtask.done;
    });
    // Save immediately to Hive so TaskCard progress updates
    widget.task.subtasks = subtasks;
    await context.read<TaskProvider>().updateTask(widget.task);
  }

  void _deleteSubtask(SubTask subtask) async {
    setState(() {
      subtasks.removeWhere((s) => s.id == subtask.id);
    });
    // Save immediately to Hive
    widget.task.subtasks = subtasks;
    await context.read<TaskProvider>().updateTask(widget.task);
  }

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.task.title);
    descriptionController = TextEditingController(
      text: widget.task.description,
    );
    selectedDate = widget.task.date;
    selectedTime = widget.task.time;
    subtasks = List.from(widget.task.subtasks);
    recurrenceType = widget.task.recurrenceType;
    reminderOffset = widget.task.reminderOffset;
    selectedPriority = widget.task.priority;
    selectedCategoryId = widget.task.categoryId;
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
        children: [
          Column(
            children: [
              const SizedBox(height: 30),
              const UpdateText(),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Column(
                  children: [
                    const Align(
                      alignment: Alignment.topLeft,
                      child: FirstText(),
                    ),
                    TaskTextField(
                      controller: titleController,
                      maxLength: 25,
                      maxLines: 8,
                      minLines: 3,
                    ),
                    Divider(
                      color: isDark ? Colors.grey[700] : Colors.grey[300],
                    ),
                    const SizedBox(height: 10),
                    const Align(alignment: Alignment.topLeft, child: SecText()),
                    TaskTextField(
                      controller: descriptionController,
                      maxLength: 100,
                      maxLines: 4,
                      minLines: 2,
                    ),
                    Divider(
                      color: isDark ? Colors.grey[700] : Colors.grey[300],
                    ),
                    const SizedBox(height: 15),

                    // Subtasks Section
                    SubtasksList(
                      subtasks: subtasks,
                      onToggle: _toggleSubtask,
                      onDelete: _deleteSubtask,
                      onAdd: _addSubtask,
                    ),

                    const SizedBox(height: 20),
                    Divider(
                      color: isDark ? Colors.grey[700] : Colors.grey[300],
                    ),
                    const SizedBox(height: 15),

                    TimeWidget(
                      time: selectedTime ?? DateTime.now(),
                      Timepicked: _pickTime,
                    ),
                    const SizedBox(height: 15),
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
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          DeleteTaskButton(
                            OnDeletePressed: () {
                              _deleteTask();
                            },
                          ),
                          SaveUpdateButton(
                            OnUpdatePressed: () {
                              _updateTask();
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
