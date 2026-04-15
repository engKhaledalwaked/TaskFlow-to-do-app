import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:to_do/data/habit_store.dart';
import 'package:to_do/l10n/app_localizations.dart';
import 'package:to_do/models/habit.dart';
import 'package:to_do/providers/habit_provider.dart';

class FakeHabitStore implements HabitStore {
  final List<Habit> _habits = <Habit>[];

  bool throwOnLoad = false;
  bool throwOnWrite = false;

  @override
  Future<List<Habit>> loadHabits() async {
    if (throwOnLoad) {
      throw Exception('load failed');
    }

    return List<Habit>.from(_habits);
  }

  @override
  Future<void> addHabit(Habit habit) async {
    _throwIfNeeded();
    _habits.add(habit);
  }

  @override
  Future<void> updateHabit(Habit habit) async {
    _throwIfNeeded();

    final index = _habits.indexWhere((h) => h.id == habit.id);
    if (index != -1) {
      _habits[index] = habit;
    } else {
      _habits.add(habit);
    }
  }

  @override
  Future<void> deleteHabit(String id) async {
    _throwIfNeeded();
    _habits.removeWhere((h) => h.id == id);
  }

  void _throwIfNeeded() {
    if (throwOnWrite) {
      throw Exception('write failed');
    }
  }
}

Habit _buildHabit({required String title}) {
  return Habit.create(title: title, emoji: '✅');
}

void main() {
  group('HabitProvider Tests', () {
    test('initialize loads habits from store', () async {
      final store = FakeHabitStore();
      final provider = HabitProvider(
        store: store,
        refreshReminders: ({required habits, required l10n}) async {},
      );

      await provider.initialize();

      expect(provider.isInitialized, isTrue);
      expect(provider.habits, isEmpty);
      expect(provider.lastError, isNull);

      provider.dispose();
    });

    test('addHabit adds item and updates statistics', () async {
      final store = FakeHabitStore();
      final provider = HabitProvider(
        store: store,
        refreshReminders: ({required habits, required l10n}) async {},
      );

      await provider.addHabit(_buildHabit(title: 'Read'));

      expect(provider.totalHabits, 1);
      expect(provider.habits.first.title, 'Read');
      expect(provider.lastError, isNull);

      provider.dispose();
    });

    test('toggleHabitToday updates completedToday', () async {
      final store = FakeHabitStore();
      final provider = HabitProvider(
        store: store,
        refreshReminders: ({required habits, required l10n}) async {},
      );

      final habit = _buildHabit(title: 'Run');
      await provider.addHabit(habit);

      expect(provider.completedToday, 0);

      await provider.toggleHabitToday(habit);

      expect(provider.completedToday, 1);
      expect(provider.todayProgress, 1);

      provider.dispose();
    });

    test('refreshes reminders when localization is passed', () async {
      final store = FakeHabitStore();
      int refreshCalls = 0;
      final provider = HabitProvider(
        store: store,
        refreshReminders: ({required habits, required l10n}) async {
          refreshCalls++;
        },
      );

      final l10n = lookupAppLocalizations(const Locale('en'));
      await provider.addHabit(_buildHabit(title: 'Meditate'), l10n);

      expect(refreshCalls, 1);

      provider.dispose();
    });

    test('captures write errors from store', () async {
      final store = FakeHabitStore()..throwOnWrite = true;
      final provider = HabitProvider(
        store: store,
        refreshReminders: ({required habits, required l10n}) async {},
      );

      await provider.addHabit(_buildHabit(title: 'Will fail'));

      expect(provider.lastError, contains('write failed'));

      provider.dispose();
    });
  });
}
