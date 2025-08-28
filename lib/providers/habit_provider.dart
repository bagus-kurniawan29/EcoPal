// lib/providers/habit_provider.dart

import 'package:flutter/material.dart';
import 'package:ecopal/models/habit.dart';

class HabitProvider with ChangeNotifier {
  final List<Habit> _habits = [
    Habit(
      id: 'h1',
      name: 'Bawa Tumbler Sendiri',
      description: 'Kurangi penggunaan botol plastik sekali pakai.',
      date: DateTime.now(),
      isCompleted: true,
    ),
    Habit(
      id: 'h2',
      name: 'Pisahkan Sampah Organik & Anorganik',
      description: 'Mempermudah proses daur ulang sampah.',
      date: DateTime.now(),
    ),
    Habit(
      id: 'h3',
      name: 'Matikan Lampu Saat Tidak Dipakai',
      description: 'Hemat energi dan kurangi jejak karbon.',
      date: DateTime.now().subtract(const Duration(days: 1)),
      isCompleted: true, // Tambah isCompleted: true untuk contoh poin
    ),
  ];

  List<Habit> get habits {
    return [..._habits];
  }

  // >>> TAMBAH INI UNTUK FITUR POIN KEBIASAAN <<<
  int get completedHabitsToday {
    final today = DateTime.now();
    return _habits.where((habit) =>
        habit.isCompleted &&
        habit.date.year == today.year &&
        habit.date.month == today.month &&
        habit.date.day == today.day).length;
  }

  int get totalHabitPoints {
    // Setiap kebiasaan selesai kita anggap 10 poin
    return _habits.where((habit) => habit.isCompleted).length * 10;
  }
  // >>> AKHIR TAMBAH INI <<<

  void addHabit(String name, String description) {
    final newHabit = Habit(
      id: DateTime.now().toString(),
      name: name,
      description: description,
      date: DateTime.now(),
    );
    _habits.add(newHabit);
    notifyListeners();
  }

  void toggleHabitCompletion(String habitId) {
    final habitIndex = _habits.indexWhere((habit) => habit.id == habitId);
    if (habitIndex >= 0) {
      _habits[habitIndex] = _habits[habitIndex].copyWith(
        isCompleted: !_habits[habitIndex].isCompleted,
      );
      notifyListeners();
    }
  }

  void deleteHabit(String habitId) {
    _habits.removeWhere((habit) => habit.id == habitId);
    notifyListeners();
  }
}