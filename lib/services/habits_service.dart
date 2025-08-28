// lib/services/habits_service.dart

import 'package:flutter/material.dart'; // Untuk debugPrint
import 'package:ecopal/models/habit.dart'; // Pastikan path-nya benar

class HabitsService {
  // Ini adalah contoh bagaimana data kebiasaan bisa disimpan/diambil dari storage lokal
  // atau berinteraksi dengan API khusus kebiasaan.

  // Method untuk mengambil daftar kebiasaan dari "storage"
  Future<List<Habit>> getHabitsFromStorage() async {
    debugPrint('Mengambil kebiasaan dari local storage (simulasi)...');
    await Future.delayed(const Duration(milliseconds: 500)); // Simulasi delay

    // Untuk demo, kita return data dummy.
    // Di sini seharusnya ada logic untuk membaca dari SharedPreferences, SQLite, dll.
    return [
      Habit(
        id: 'mock_h1',
        name: 'Mematikan Keran Air',
        description: 'Pastikan keran tertutup rapat setelah digunakan.',
        date: DateTime.now().subtract(const Duration(days: 2)),
        isCompleted: true,
      ),
      Habit(
        id: 'mock_h2',
        name: 'Gunakan Tas Kain',
        description: 'Bawa tas belanja sendiri saat berbelanja.',
        date: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];
  }

  // Method untuk menyimpan kebiasaan baru ke "storage"
  Future<bool> saveHabitToStorage(Habit habit) async {
    debugPrint('Menyimpan kebiasaan "${habit.name}" ke storage (simulasi)...');
    await Future.delayed(const Duration(milliseconds: 300)); // Simulasi delay
    // Di sini seharusnya ada logic untuk menyimpan ke SharedPreferences, SQLite, dll.
    return true; // Berhasil disimpan
  }

  // Method untuk memperbarui kebiasaan di "storage"
  Future<bool> updateHabitInStorage(Habit habit) async {
    debugPrint('Memperbarui kebiasaan "${habit.name}" di storage (simulasi)...');
    await Future.delayed(const Duration(milliseconds: 300));
    return true;
  }

  // Method untuk menghapus kebiasaan dari "storage"
  Future<bool> deleteHabitFromStorage(String id) async {
    debugPrint('Menghapus kebiasaan dengan ID "$id" dari storage (simulasi)...');
    await Future.delayed(const Duration(milliseconds: 300));
    return true;
  }
}