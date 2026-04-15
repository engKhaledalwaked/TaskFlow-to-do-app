import 'package:hive_flutter/adapters.dart';
import 'package:to_do/models/habit.dart';

abstract class HabitStore {
  Future<List<Habit>> loadHabits();

  Future<void> addHabit(Habit habit);

  Future<void> updateHabit(Habit habit);

  Future<void> deleteHabit(String id);
}

class HiveHabitStore implements HabitStore {
  static const String boxName = 'habitsBox';

  Future<Box<Habit>> _openBox() async {
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box<Habit>(boxName);
    }

    return Hive.openBox<Habit>(boxName);
  }

  @override
  Future<List<Habit>> loadHabits() async {
    final box = await _openBox();
    return box.values.toList();
  }

  @override
  Future<void> addHabit(Habit habit) async {
    final box = await _openBox();
    await box.put(habit.id, habit);
  }

  @override
  Future<void> updateHabit(Habit habit) async {
    if (habit.isInBox) {
      await habit.save();
      return;
    }

    final box = await _openBox();
    await box.put(habit.id, habit);
  }

  @override
  Future<void> deleteHabit(String id) async {
    final box = await _openBox();
    await box.delete(id);
  }
}
