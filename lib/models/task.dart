import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';

part 'task.g.dart';

// Recurrence type enum
@HiveType(typeId: 3)
enum RecurrenceType {
  @HiveField(0)
  none,
  @HiveField(1)
  daily,
  @HiveField(2)
  weekly,
  @HiveField(3)
  monthly,
}

// Priority level enum for tasks
@HiveType(typeId: 5)
enum TaskPriority {
  @HiveField(0)
  low, // 🟢 Low priority
  @HiveField(1)
  medium, // 🟡 Medium priority
  @HiveField(2)
  high, // 🟠 High priority
  @HiveField(3)
  urgent, // 🔴 Urgent priority
}

@HiveType(typeId: 0)
class Task extends HiveObject {
  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.time,
    required this.date,
    required this.done,
    List<SubTask>? subtasks,
    this.recurrenceType = RecurrenceType.none,
    this.reminderEnabled = false,
    this.reminderOffset,
    this.categoryId,
    this.priority = TaskPriority.medium,
  }) : subtasks = subtasks ?? [];

  @HiveField(0)
  final String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  DateTime time;

  @HiveField(4)
  DateTime date;

  @HiveField(5)
  bool done;

  @HiveField(6)
  List<SubTask> subtasks;

  @HiveField(7, defaultValue: RecurrenceType.none)
  RecurrenceType recurrenceType;

  @HiveField(8, defaultValue: false)
  bool reminderEnabled;

  @HiveField(11)
  Duration? reminderOffset;

  @HiveField(9)
  String? categoryId;

  @HiveField(10, defaultValue: TaskPriority.medium)
  TaskPriority priority;

  factory Task.create({
    required String? title,
    required String? description,
    DateTime? time,
    DateTime? date,
    required bool done,
    List<SubTask>? subtasks,
    RecurrenceType recurrenceType = RecurrenceType.none,
    bool reminderEnabled = false,
    Duration? reminderOffset,
    String? categoryId,
    TaskPriority priority = TaskPriority.medium,
  }) => Task(
    id: const Uuid().v1(),
    title: title ?? "",
    description: description ?? "",
    time: time ?? DateTime.now(),
    date: date ?? DateTime.now(),
    done: done,
    subtasks: subtasks ?? [],
    recurrenceType: recurrenceType,
    reminderEnabled: reminderEnabled,
    reminderOffset: reminderOffset,
    categoryId: categoryId,
    priority: priority,
  );

  // Calculate subtask progress
  double get subtaskProgress {
    if (subtasks.isEmpty) return 0;
    final completed = subtasks.where((s) => s.done).length;
    return completed / subtasks.length;
  }

  int get completedSubtasks => subtasks.where((s) => s.done).length;

  bool get isRecurring => recurrenceType != RecurrenceType.none;

  // Get next occurrence date
  DateTime getNextOccurrence() {
    switch (recurrenceType) {
      case RecurrenceType.daily:
        return date.add(const Duration(days: 1));
      case RecurrenceType.weekly:
        return date.add(const Duration(days: 7));
      case RecurrenceType.monthly:
        return DateTime(
          date.year,
          date.month + 1,
          date.day,
          time.hour,
          time.minute,
        );
      case RecurrenceType.none:
        return date;
    }
  }

  // Get recurrence label
  String get recurrenceLabel {
    switch (recurrenceType) {
      case RecurrenceType.daily:
        return 'Daily';
      case RecurrenceType.weekly:
        return 'Weekly';
      case RecurrenceType.monthly:
        return 'Monthly';
      case RecurrenceType.none:
        return 'No repeat';
    }
  }

  // Get priority color
  int get priorityColor {
    switch (priority) {
      case TaskPriority.urgent:
        return 0xFFEF4444; // Red
      case TaskPriority.high:
        return 0xFFF97316; // Orange
      case TaskPriority.medium:
        return 0xFFEAB308; // Yellow
      case TaskPriority.low:
        return 0xFF22C55E; // Green
    }
  }
}

@HiveType(typeId: 2)
class SubTask extends HiveObject {
  SubTask({required this.id, required this.title, required this.done});

  @HiveField(0)
  final String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  bool done;

  factory SubTask.create({required String title, bool done = false}) =>
      SubTask(id: const Uuid().v1(), title: title, done: done);
}
