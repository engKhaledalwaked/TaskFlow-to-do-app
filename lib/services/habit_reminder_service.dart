import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:to_do/l10n/app_localizations.dart';
import 'package:to_do/models/habit.dart';
import 'package:to_do/services/notification_service.dart';

/// Service to manage habit reminder notifications
class HabitReminderService {
  static final HabitReminderService _instance =
      HabitReminderService._internal();
  factory HabitReminderService() => _instance;
  HabitReminderService._internal();

  static const String _habitRemindersKey = 'habit_reminders_enabled';
  static const int _habitReminderBaseId =
      10000; // Base ID to avoid conflicts with task notifications

  final Random _random = Random();

  /// Check if habit reminders are enabled
  Future<bool> isEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_habitRemindersKey) ?? false;
  }

  /// Enable or disable habit reminders
  Future<void> setEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_habitRemindersKey, enabled);
  }

  /// Get a random motivational quote based on the current locale
  String getRandomQuote(AppLocalizations l10n) {
    final quotes = [
      l10n.quote1,
      l10n.quote2,
      l10n.quote3,
      l10n.quote4,
      l10n.quote5,
      l10n.quote6,
      l10n.quote7,
      l10n.quote8,
      l10n.quote9,
      l10n.quote10,
      l10n.quote11,
      l10n.quote12,
      l10n.quote13,
      l10n.quote14,
      l10n.quote15,
      l10n.quote16,
      l10n.quote17,
      l10n.quote18,
      l10n.quote19,
      l10n.quote20,
    ];

    return quotes[_random.nextInt(quotes.length)];
  }

  /// Schedule periodic reminders for all incomplete habits (every 4 hours)
  Future<void> scheduleHabitReminders({
    required List<Habit> habits,
    required AppLocalizations l10n,
  }) async {
    final enabled = await isEnabled();
    if (!enabled) {
      debugPrint('Habit reminders are disabled');
      return;
    }

    // Get incomplete habits (not completed today)
    final incompleteHabits = habits.where((h) => !h.isCompletedToday).toList();

    if (incompleteHabits.isEmpty) {
      debugPrint('No incomplete habits to remind');
      return;
    }

    final notificationService = NotificationService();
    await notificationService.initialize();

    // Schedule reminders for each habit at 4-hour intervals
    // We'll schedule for the next 24 hours (6 reminders per habit)
    final now = DateTime.now();

    for (int i = 0; i < incompleteHabits.length; i++) {
      final habit = incompleteHabits[i];
      final randomQuote = getRandomQuote(l10n);

      // Schedule notifications at 4-hour intervals (up to 6 per day)
      // We start from the current time + 4 hours to avoid immediate notifications
      for (int j = 1; j <= 6; j++) {
        final scheduledTime = now.add(Duration(hours: 4 * j));

        // Skip if the time is essentially "now" or in the past (though adding hours prevents this primarily)
        if (scheduledTime.isBefore(now)) continue;

        final notificationId = _habitReminderBaseId + (i * 10) + (j - 1);

        await notificationService.scheduleTaskReminder(
          id: notificationId,
          taskId: habit.id,
          title: l10n.habitReminderTitle,
          body: l10n.habitReminderBody(habit.emoji, habit.title, randomQuote),
          scheduledTime: scheduledTime,
        );

        debugPrint(
          'Scheduled habit reminder for ${habit.title} at $scheduledTime',
        );
      }
    }
  }

  /// Cancel all habit reminder notifications
  Future<void> cancelHabitReminders({required List<Habit> habits}) async {
    final notificationService = NotificationService();

    // Cancel up to 100 habit notifications (10 habits * 10 notification slots each)
    for (int i = 0; i < 100; i++) {
      await notificationService.cancelNotification(_habitReminderBaseId + i);
    }

    debugPrint('Cancelled all habit reminder notifications');
  }

  /// Refresh habit reminders (cancel old and schedule new)
  Future<void> refreshHabitReminders({
    required List<Habit> habits,
    required AppLocalizations l10n,
  }) async {
    await cancelHabitReminders(habits: habits);
    await scheduleHabitReminders(habits: habits, l10n: l10n);
  }
}
