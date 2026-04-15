import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:home_widget/home_widget.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:to_do/models/task.dart';

/// Service to manage Home Screen Widget data synchronization
class WidgetService {
  static const String appGroupId = 'group.com.example.to_do';
  static const String androidWidgetName = 'TaskWidgetProvider';
  static const String iOSWidgetName = 'TaskWidget';

  static bool get _isSupportedPlatform {
    if (kIsWeb) {
      return false;
    }
    return Platform.isAndroid || Platform.isIOS;
  }

  /// Initialize the widget service
  static Future<void> initialize() async {
    if (!_isSupportedPlatform) return;

    await HomeWidget.setAppGroupId(appGroupId);

    // Register callback for widget interactions
    HomeWidget.widgetClicked.listen((uri) {
      if (uri != null) {
        _handleWidgetCallback(uri);
      }
    });
  }

  /// Handle widget interaction callbacks
  static Future<void> _handleWidgetCallback(Uri uri) async {
    if (uri.host == 'toggle_task') {
      final taskId = uri.queryParameters['id'];
      if (taskId != null) {
        await toggleTaskFromWidget(taskId);
      }
    }
  }

  /// Toggle task completion status from widget
  static Future<void> toggleTaskFromWidget(String taskId) async {
    try {
      final tasksBox = Hive.box<Task>('tasksBox');
      final task = tasksBox.values.firstWhere(
        (t) => t.id == taskId,
        orElse: () => throw Exception('Task not found'),
      );

      task.done = !task.done;
      await task.save();

      // Update widget to reflect change
      await updateWidget();
    } catch (e) {
      debugPrint('Failed to toggle task from widget: $e');
    }
  }

  /// Update the widget with current tasks data
  static Future<void> updateWidget() async {
    if (!_isSupportedPlatform) return;

    try {
      final tasksBox = Hive.box<Task>('tasksBox');
      final allTasks = tasksBox.values.toList();

      // Get today's tasks
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      final todayTasks = allTasks.where((task) {
        final taskDate = DateTime(
          task.date.year,
          task.date.month,
          task.date.day,
        );
        return taskDate.isAtSameMomentAs(today);
      }).toList();

      // Sort by priority (high first), then incomplete first, then by time
      todayTasks.sort((a, b) {
        // Incomplete tasks come first
        if (a.done != b.done) {
          return a.done ? 1 : -1;
        }
        // Higher priority first
        final priorityCompare = _getPriorityValue(
          b.priority,
        ).compareTo(_getPriorityValue(a.priority));
        if (priorityCompare != 0) {
          return priorityCompare;
        }
        return a.time.compareTo(b.time);
      });

      // Calculate stats
      final totalCount = todayTasks.length;
      final completedCount = todayTasks.where((t) => t.done).length;

      // Get first 4 tasks
      final displayTasks = todayTasks.take(4).toList();

      // Prepare data for widget
      final dateFormatted = DateFormat('EEEE, MMM d').format(now);

      // Save data to shared preferences for widget access
      await HomeWidget.saveWidgetData<String>('date', dateFormatted);
      await HomeWidget.saveWidgetData<int>('total_count', totalCount);
      await HomeWidget.saveWidgetData<int>('completed_count', completedCount);

      // Save task details (up to 4)
      for (int i = 0; i < 4; i++) {
        if (i < displayTasks.length) {
          final task = displayTasks[i];
          await HomeWidget.saveWidgetData<String>('task_$i', task.title);
          await HomeWidget.saveWidgetData<bool>(
            'task_${i}_completed',
            task.done,
          );
          await HomeWidget.saveWidgetData<String>('task_${i}_id', task.id);
          await HomeWidget.saveWidgetData<String>(
            'task_${i}_time',
            _formatTime(task.time),
          );
          await HomeWidget.saveWidgetData<int>(
            'task_${i}_priority',
            _getPriorityValue(task.priority),
          );
        } else {
          await HomeWidget.saveWidgetData<String>('task_$i', '');
          await HomeWidget.saveWidgetData<bool>('task_${i}_completed', false);
          await HomeWidget.saveWidgetData<String>('task_${i}_id', '');
          await HomeWidget.saveWidgetData<String>('task_${i}_time', '');
          await HomeWidget.saveWidgetData<int>('task_${i}_priority', 0);
        }
      }

      // Update the widget
      await HomeWidget.updateWidget(
        androidName: androidWidgetName,
        iOSName: iOSWidgetName,
      );
    } catch (e) {
      // Silently fail - widget update is not critical
      debugPrint('Widget update failed: $e');
    }
  }

  /// Convert priority enum to int value (0=low, 1=medium, 2=high)
  static int _getPriorityValue(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return 2;
      case TaskPriority.medium:
        return 1;
      case TaskPriority.low:
      default:
        return 0;
    }
  }

  /// Format time for display
  static String _formatTime(DateTime time) {
    return DateFormat('HH:mm').format(time);
  }

  /// Clear all widget data
  static Future<void> clearWidgetData() async {
    if (!_isSupportedPlatform) return;

    await HomeWidget.saveWidgetData<String>('date', '');
    await HomeWidget.saveWidgetData<int>('total_count', 0);
    await HomeWidget.saveWidgetData<int>('completed_count', 0);

    for (int i = 0; i < 4; i++) {
      await HomeWidget.saveWidgetData<String>('task_$i', '');
      await HomeWidget.saveWidgetData<bool>('task_${i}_completed', false);
      await HomeWidget.saveWidgetData<String>('task_${i}_id', '');
      await HomeWidget.saveWidgetData<String>('task_${i}_time', '');
      await HomeWidget.saveWidgetData<int>('task_${i}_priority', 0);
    }

    await HomeWidget.updateWidget(
      androidName: androidWidgetName,
      iOSName: iOSWidgetName,
    );
  }
}
