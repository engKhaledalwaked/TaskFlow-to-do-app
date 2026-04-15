import 'package:flutter/foundation.dart';
import 'package:to_do/data/hive_data_store.dart';
import 'package:to_do/data/task_data_store.dart';
import 'package:to_do/models/task.dart';
import 'package:to_do/services/widget_service.dart';

class TaskProvider extends ChangeNotifier {
  final TaskDataStore _dataStore;
  final Future<void> Function() _syncWidget;
  final Future<void> Function() _clearWidget;
  final bool _listenToStoreChanges;

  bool _isStoreListenerAttached = false;
  List<Task> _tasks = [];
  bool _isLoading = false;
  String? _lastError;

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get lastError => _lastError;

  int get totalTasks => _tasks.length;
  int get completedTasks => _tasks.where((task) => task.done).length;
  double get progress => totalTasks == 0 ? 0 : completedTasks / totalTasks;

  TaskProvider({
    TaskDataStore? dataStore,
    Future<void> Function()? syncWidget,
    Future<void> Function()? clearWidget,
    bool listenToStoreChanges = true,
  }) : _dataStore = dataStore ?? HiveDataStore(),
       _syncWidget = syncWidget ?? WidgetService.updateWidget,
       _clearWidget = clearWidget ?? WidgetService.clearWidgetData,
       _listenToStoreChanges = listenToStoreChanges {
    _loadTasks();
    if (_listenToStoreChanges) {
      _listenToChanges();
    }
  }

  void _loadTasks() {
    try {
      _tasks = _dataStore.getAllTasks();
      _tasks.sort((a, b) => a.date.compareTo(b.date));
      _lastError = null;
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
    }

    notifyListeners();
  }

  void _listenToChanges() {
    if (_isStoreListenerAttached) return;
    _dataStore.addListener(_loadTasks);
    _isStoreListenerAttached = true;
  }

  void _refreshIfStoreListenerDisabled() {
    if (!_listenToStoreChanges) {
      _loadTasks();
    }
  }

  Future<void> addTask(Task task) async {
    _isLoading = true;
    _lastError = null;
    notifyListeners();

    try {
      await _dataStore.addTask(task: task);
      await _syncWidget();
      _refreshIfStoreListenerDisabled();
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateTask(Task task) async {
    try {
      await _dataStore.updateTask(task: task);
      _lastError = null;
      await _syncWidget();
      _refreshIfStoreListenerDisabled();
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
    }

    if (!_listenToStoreChanges || _lastError != null) {
      notifyListeners();
    }
  }

  Future<void> deleteTask(String id) async {
    try {
      await _dataStore.deleteTask(id: id);
      _lastError = null;
      await _syncWidget();
      _refreshIfStoreListenerDisabled();
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
    }

    if (!_listenToStoreChanges || _lastError != null) {
      notifyListeners();
    }
  }

  Future<void> toggleTaskDone(Task task) async {
    try {
      task.done = !task.done;
      await _dataStore.updateTask(task: task);
      _lastError = null;
      await _syncWidget();
      _refreshIfStoreListenerDisabled();
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
    }

    if (!_listenToStoreChanges || _lastError != null) {
      notifyListeners();
    }
  }

  Future<void> clearAllTasks() async {
    try {
      await _dataStore.clearAllTasks();
      _lastError = null;
      await _clearWidget();
      _refreshIfStoreListenerDisabled();
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
    }

    if (!_listenToStoreChanges || _lastError != null) {
      notifyListeners();
    }
  }

  Task? getTask(String id) {
    return _dataStore.getTask(id: id);
  }

  void clearError() {
    _lastError = null;
    notifyListeners();
  }

  void _setError(Object error, StackTrace stackTrace) {
    _lastError = error.toString();
    debugPrint('TaskProvider error: $error');
    debugPrintStack(stackTrace: stackTrace);
  }

  @override
  void dispose() {
    if (_isStoreListenerAttached) {
      _dataStore.removeListener(_loadTasks);
      _isStoreListenerAttached = false;
    }
    super.dispose();
  }
}
