import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';

part 'habit.g.dart';

@HiveType(typeId: 4)
class Habit extends HiveObject {
  Habit({
    required this.id,
    required this.title,
    required this.emoji,
    required this.createdAt,
    List<DateTime>? completedDates,
    this.goalDays,
  }) : completedDates = completedDates ?? [];

  @HiveField(0)
  final String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String emoji;

  @HiveField(3)
  final DateTime createdAt;

  @HiveField(4)
  List<DateTime> completedDates;

  @HiveField(5, defaultValue: null)
  int? goalDays;

  factory Habit.create({
    required String title,
    required String emoji,
    int? goalDays,
  }) => Habit(
    id: const Uuid().v1(),
    title: title,
    emoji: emoji,
    createdAt: DateTime.now(),
    completedDates: [],
    goalDays: goalDays,
  );

  // Check if habit is completed today
  bool get isCompletedToday {
    final today = DateTime.now();
    return completedDates.any(
      (date) =>
          date.year == today.year &&
          date.month == today.month &&
          date.day == today.day,
    );
  }

  // Toggle today's completion
  void toggleToday() {
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);

    if (isCompletedToday) {
      completedDates.removeWhere(
        (date) =>
            date.year == today.year &&
            date.month == today.month &&
            date.day == today.day,
      );
    } else {
      completedDates.add(todayDate);
    }
  }

  // Total completed days
  int get totalCompletedDays => completedDates.length;

  // Goal progress (0.0 to 1.0)
  double get goalProgress {
    if (goalDays == null || goalDays == 0) return 0;
    return (totalCompletedDays / goalDays!).clamp(0.0, 1.0);
  }

  // Days remaining to goal
  int get daysRemainingToGoal {
    if (goalDays == null) return 0;
    return (goalDays! - totalCompletedDays).clamp(0, goalDays!);
  }

  // Has goal
  bool get hasGoal => goalDays != null && goalDays! > 0;

  // Goal reached
  bool get isGoalReached => hasGoal && totalCompletedDays >= goalDays!;

  // Calculate current streak
  int get currentStreak {
    if (completedDates.isEmpty) return 0;

    final sortedDates = List<DateTime>.from(completedDates)
      ..sort((a, b) => b.compareTo(a));

    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    final yesterday = todayDate.subtract(const Duration(days: 1));

    final latestDate = DateTime(
      sortedDates.first.year,
      sortedDates.first.month,
      sortedDates.first.day,
    );

    if (latestDate != todayDate && latestDate != yesterday) {
      return 0;
    }

    int streak = 0;
    DateTime checkDate = latestDate;

    for (final date in sortedDates) {
      final normalizedDate = DateTime(date.year, date.month, date.day);

      if (normalizedDate == checkDate) {
        streak++;
        checkDate = checkDate.subtract(const Duration(days: 1));
      } else if (normalizedDate.isBefore(checkDate)) {
        break;
      }
    }

    return streak;
  }

  // Best streak ever
  int get bestStreak {
    if (completedDates.isEmpty) return 0;

    final sortedDates = List<DateTime>.from(completedDates)
      ..sort((a, b) => a.compareTo(b));

    int maxStreak = 1;
    int currentStreakCount = 1;

    for (int i = 1; i < sortedDates.length; i++) {
      final prev = DateTime(
        sortedDates[i - 1].year,
        sortedDates[i - 1].month,
        sortedDates[i - 1].day,
      );
      final curr = DateTime(
        sortedDates[i].year,
        sortedDates[i].month,
        sortedDates[i].day,
      );
      final diff = curr.difference(prev).inDays;

      if (diff == 1) {
        currentStreakCount++;
        maxStreak = currentStreakCount > maxStreak
            ? currentStreakCount
            : maxStreak;
      } else if (diff > 1) {
        currentStreakCount = 1;
      }
    }

    return maxStreak;
  }

  // Calculate completion rate for last 7 days
  double get weeklyRate {
    final today = DateTime.now();
    int completed = 0;

    for (int i = 0; i < 7; i++) {
      final checkDate = today.subtract(Duration(days: i));
      if (completedDates.any(
        (date) =>
            date.year == checkDate.year &&
            date.month == checkDate.month &&
            date.day == checkDate.day,
      )) {
        completed++;
      }
    }

    return completed / 7;
  }

  // Calculate completion rate for last 30 days
  double get monthlyRate {
    final today = DateTime.now();
    int completed = 0;

    for (int i = 0; i < 30; i++) {
      final checkDate = today.subtract(Duration(days: i));
      if (completedDates.any(
        (date) =>
            date.year == checkDate.year &&
            date.month == checkDate.month &&
            date.day == checkDate.day,
      )) {
        completed++;
      }
    }

    return completed / 30;
  }

  // Get last 7 days completion status
  List<bool> get last7DaysStatus {
    final today = DateTime.now();
    List<bool> status = [];

    for (int i = 6; i >= 0; i--) {
      final checkDate = today.subtract(Duration(days: i));
      status.add(
        completedDates.any(
          (date) =>
              date.year == checkDate.year &&
              date.month == checkDate.month &&
              date.day == checkDate.day,
        ),
      );
    }

    return status;
  }

  // Get completion status for current month (for calendar view)
  Map<int, bool> get currentMonthStatus {
    final today = DateTime.now();
    final Map<int, bool> status = {};

    for (int day = 1; day <= today.day; day++) {
      status[day] = completedDates.any(
        (date) =>
            date.year == today.year &&
            date.month == today.month &&
            date.day == day,
      );
    }

    return status;
  }
}
