import 'package:flutter/material.dart';
import 'package:to_do/data/habit_store.dart';
import 'package:to_do/l10n/app_localizations.dart';
import 'package:to_do/services/habit_reminder_service.dart';
import 'package:to_do/models/habit.dart';

typedef RefreshHabitReminders =
    Future<void> Function({
      required List<Habit> habits,
      required AppLocalizations l10n,
    });

class HabitProvider extends ChangeNotifier {
  final HabitStore _store;
  final RefreshHabitReminders _refreshReminders;

  List<Habit> _habits = [];
  bool _isInitialized = false;
  String? _lastError;
  bool _isLoading = false;

  List<Habit> get habits => _habits;
  bool get isInitialized => _isInitialized;
  bool get isLoading => _isLoading;
  String? get lastError => _lastError;

  HabitProvider({HabitStore? store, RefreshHabitReminders? refreshReminders})
    : _store = store ?? HiveHabitStore(),
      _refreshReminders =
          refreshReminders ?? HabitReminderService().refreshHabitReminders {
    _ensureInitialized();
  }

  Future<void> initialize() async {
    await _ensureInitialized();
  }

  Future<void> _ensureInitialized() async {
    if (_isInitialized) return;
    await _loadHabits();
  }

  Future<void> _loadHabits() async {
    _isLoading = true;
    try {
      _habits = await _store.loadHabits();
      _isInitialized = true;
      _lastError = null;
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
      _habits = [];
      _isInitialized = false;
    } finally {
      _isLoading = false;
    }

    notifyListeners();
  }

  Future<void> _refreshRemindersIfNeeded(AppLocalizations? l10n) async {
    if (l10n == null) return;

    try {
      await _refreshReminders(habits: _habits, l10n: l10n);
      _lastError = null;
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
    }
  }

  Future<void> addHabit(Habit habit, [AppLocalizations? l10n]) async {
    await _ensureInitialized();
    if (!_isInitialized) return;

    try {
      await _store.addHabit(habit);
      _habits = await _store.loadHabits();
      _lastError = null;
      notifyListeners();
      await _refreshRemindersIfNeeded(l10n);
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
      notifyListeners();
    }
  }

  Future<void> updateHabit(Habit habit, [AppLocalizations? l10n]) async {
    await _ensureInitialized();
    if (!_isInitialized) return;

    try {
      await _store.updateHabit(habit);
      _habits = await _store.loadHabits();
      _lastError = null;
      notifyListeners();
      await _refreshRemindersIfNeeded(l10n);
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
      notifyListeners();
    }
  }

  Future<void> deleteHabit(String id, [AppLocalizations? l10n]) async {
    await _ensureInitialized();
    if (!_isInitialized) return;

    try {
      await _store.deleteHabit(id);
      _habits = await _store.loadHabits();
      _lastError = null;
      notifyListeners();
      await _refreshRemindersIfNeeded(l10n);
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
      notifyListeners();
    }
  }

  Future<void> toggleHabitToday(Habit habit, [AppLocalizations? l10n]) async {
    await _ensureInitialized();
    if (!_isInitialized) return;

    try {
      habit.toggleToday();
      await _store.updateHabit(habit);
      _habits = await _store.loadHabits();
      _lastError = null;
      notifyListeners();
      await _refreshRemindersIfNeeded(l10n);
    } catch (error, stackTrace) {
      _setError(error, stackTrace);
      notifyListeners();
    }
  }

  void clearError() {
    _lastError = null;
    notifyListeners();
  }

  void _setError(Object error, StackTrace stackTrace) {
    _lastError = error.toString();
    debugPrint('HabitProvider error: $error');
    debugPrintStack(stackTrace: stackTrace);
  }

  // Statistics
  int get totalHabits => _habits.length;

  int get completedToday => _habits.where((h) => h.isCompletedToday).length;

  double get todayProgress {
    if (_habits.isEmpty) return 0;
    return completedToday / totalHabits;
  }

  int get longestStreak {
    if (_habits.isEmpty) return 0;
    return _habits.map((h) => h.currentStreak).reduce((a, b) => a > b ? a : b);
  }
}
