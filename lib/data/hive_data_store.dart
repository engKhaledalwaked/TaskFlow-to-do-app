import 'package:flutter/foundation.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:to_do/data/task_data_store.dart';
import 'package:to_do/models/task.dart';

class HiveDataStore implements TaskDataStore {
  static const boxName = 'tasksBox';
  final Box<Task> _box;

  HiveDataStore({Box<Task>? box}) : _box = box ?? Hive.box<Task>(boxName);

  @visibleForTesting
  Box<Task> get box => _box;

  @override
  List<Task> getAllTasks() {
    return _box.values.toList();
  }

  @override
  Future<void> addTask({required Task task}) async {
    await _box.put(task.id, task);
  }

  @override
  Task? getTask({required String id}) {
    return _box.get(id);
  }

  @override
  Future<void> deleteTask({required String id}) async {
    await _box.delete(id);
  }

  @override
  Future<void> updateTask({required Task task}) async {
    await _box.put(task.id, task);
  }

  @override
  Future<void> clearAllTasks() async {
    await _box.clear();
  }

  @override
  void addListener(VoidCallback listener) {
    _box.listenable().addListener(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    _box.listenable().removeListener(listener);
  }
}
