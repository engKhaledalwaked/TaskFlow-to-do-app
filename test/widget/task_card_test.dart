import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:to_do/data/task_data_store.dart';
import 'package:to_do/models/task.dart';
import 'package:to_do/providers/task_provider.dart';
import 'package:to_do/widgets/task_info/TaskCard.dart';

class FakeTaskDataStore implements TaskDataStore {
  final Map<String, Task> _tasks = <String, Task>{};
  final List<VoidCallback> _listeners = <VoidCallback>[];

  @override
  Future<void> addTask({required Task task}) async {
    _tasks[task.id] = task;
    _notify();
  }

  @override
  void addListener(VoidCallback listener) {
    _listeners.add(listener);
  }

  @override
  Future<void> clearAllTasks() async {
    _tasks.clear();
    _notify();
  }

  @override
  Future<void> deleteTask({required String id}) async {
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
    _tasks[task.id] = task;
    _notify();
  }

  void _notify() {
    for (final listener in List<VoidCallback>.from(_listeners)) {
      listener();
    }
  }
}

Task _buildTask({required String title, bool done = false}) {
  return Task.create(title: title, description: 'Widget task', done: done);
}

Widget _buildTestApp({required Task task, required TaskProvider taskProvider}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<TaskProvider>.value(value: taskProvider),
    ],
    child: MaterialApp(
      home: Scaffold(body: TaskCard(task: task)),
    ),
  );
}

void main() {
  group('TaskCard Widget Tests', () {
    testWidgets('TaskCard should display task title', (tester) async {
      final store = FakeTaskDataStore();
      final task = _buildTask(title: 'Buy milk');
      final provider = TaskProvider(
        dataStore: store,
        syncWidget: () async {},
        clearWidget: () async {},
      );

      await tester.pumpWidget(
        _buildTestApp(task: task, taskProvider: provider),
      );

      expect(find.text('Buy milk'), findsOneWidget);
      expect(find.text('Widget task'), findsOneWidget);

      provider.dispose();
    });

    testWidgets('TaskCard should show checked state when done', (tester) async {
      final store = FakeTaskDataStore();
      final task = _buildTask(title: 'Done task', done: true);
      final provider = TaskProvider(
        dataStore: store,
        syncWidget: () async {},
        clearWidget: () async {},
      );

      await tester.pumpWidget(
        _buildTestApp(task: task, taskProvider: provider),
      );

      final animatedOpacity = tester.widget<AnimatedOpacity>(
        find.byType(AnimatedOpacity),
      );
      expect(animatedOpacity.opacity, 1);

      provider.dispose();
    });

    testWidgets('Tapping checkbox should toggle done state', (tester) async {
      final store = FakeTaskDataStore();
      final task = _buildTask(title: 'Tap me', done: false);
      final provider = TaskProvider(
        dataStore: store,
        syncWidget: () async {},
        clearWidget: () async {},
      );

      await tester.pumpWidget(
        _buildTestApp(task: task, taskProvider: provider),
      );

      await tester.tap(find.byType(GestureDetector).first);
      await tester.pumpAndSettle();

      expect(task.done, isTrue);

      provider.dispose();
    });
  });
}
