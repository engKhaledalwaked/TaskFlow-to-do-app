import 'package:flutter/foundation.dart';
import 'package:to_do/models/task.dart';

abstract class TaskDataStore {
  List<Task> getAllTasks();

  Future<void> addTask({required Task task});

  Task? getTask({required String id});

  Future<void> deleteTask({required String id});

  Future<void> updateTask({required Task task});

  Future<void> clearAllTasks();

  void addListener(VoidCallback listener);

  void removeListener(VoidCallback listener);
}
