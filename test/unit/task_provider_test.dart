import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:to_do/data/task_data_store.dart';
import 'package:to_do/models/task.dart';
import 'package:to_do/providers/task_provider.dart';

class FakeTaskDataStore implements TaskDataStore {
  final Map<String, Task> _tasks = <String, Task>{};
  final List<VoidCallback> _listeners = <VoidCallback>[];

  bool throwOnWrite = false;

  @override
  Future<void> addTask({required Task task}) async {
    _throwIfNeeded();
    _tasks[task.id] = task;
    _notify();
  }

  @override
  void addListener(VoidCallback listener) {
    _listeners.add(listener);
  }

  @override
  Future<void> clearAllTasks() async {
    _throwIfNeeded();
    _tasks.clear();
    _notify();
  }

  @override
  Future<void> deleteTask({required String id}) async {
    _throwIfNeeded();
    _tasks.remove(id);
    _notify();
  }

  @override
  List<Task> getAllTasks() {
    return _tasks.values.toList();
  }

  @override
  Task? getTask({required String id}) {
    return _tasks[id];
  }

  @override
  void removeListener(VoidCallback listener) {
    _listeners.remove(listener);
  }

  @override
  Future<void> updateTask({required Task task}) async {
    _throwIfNeeded();
    _tasks[task.id] = task;
    _notify();
  }

  void _notify() {
    for (final listener in List<VoidCallback>.from(_listeners)) {
      listener();
    }
  }

  void _throwIfNeeded() {
    if (throwOnWrite) {
      throw Exception('store write failed');
    }
  }
}

Task _buildTask({required String title, bool done = false}) {
  return Task.create(title: title, description: 'desc', done: done);
}

void main() {
  group('TaskProvider Tests', () {
    test('initial state has empty tasks and zero progress', () {
      final store = FakeTaskDataStore();
      final provider = TaskProvider(
        dataStore: store,
        syncWidget: () async {},
        clearWidget: () async {},
      );

      expect(provider.tasks, isEmpty);
      expect(provider.totalTasks, 0);
      expect(provider.completedTasks, 0);
      expect(provider.progress, 0);
      expect(provider.lastError, isNull);

      provider.dispose();
    });

    test('addTask updates totals and progress', () async {
      final store = FakeTaskDataStore();
      int widgetSyncCalls = 0;

      final provider = TaskProvider(
        dataStore: store,
        syncWidget: () async {
          widgetSyncCalls++;
        },
        clearWidget: () async {},
      );

      final task = _buildTask(title: 'Task A');
      await provider.addTask(task);

      expect(provider.totalTasks, 1);
      expect(provider.completedTasks, 0);
      expect(provider.progress, 0);
      expect(widgetSyncCalls, 1);
      expect(provider.lastError, isNull);

      provider.dispose();
    });

    test('toggleTaskDone updates completion stats', () async {
      final store = FakeTaskDataStore();
      final provider = TaskProvider(
        dataStore: store,
        syncWidget: () async {},
        clearWidget: () async {},
      );

      final task = _buildTask(title: 'Task B', done: false);
      await provider.addTask(task);
      await provider.toggleTaskDone(task);

      expect(task.done, isTrue);
      expect(provider.completedTasks, 1);
      expect(provider.progress, 1);

      provider.dispose();
    });

    test(
      'clearAllTasks empties list and triggers clear widget callback',
      () async {
        final store = FakeTaskDataStore();
        int clearWidgetCalls = 0;

        final provider = TaskProvider(
          dataStore: store,
          syncWidget: () async {},
          clearWidget: () async {
            clearWidgetCalls++;
          },
        );

        await provider.addTask(_buildTask(title: 'Task C'));
        await provider.clearAllTasks();

        expect(provider.tasks, isEmpty);
        expect(clearWidgetCalls, 1);

        provider.dispose();
      },
    );

    test('captures errors from data store writes', () async {
      final store = FakeTaskDataStore()..throwOnWrite = true;
      final provider = TaskProvider(
        dataStore: store,
        syncWidget: () async {},
        clearWidget: () async {},
      );

      await provider.addTask(_buildTask(title: 'Will fail'));

      expect(provider.lastError, contains('store write failed'));
      expect(provider.isLoading, isFalse);

      provider.dispose();
    });
  });
}
