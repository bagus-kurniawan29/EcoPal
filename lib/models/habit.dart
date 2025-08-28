// lib/models/habit.dart

class Habit {
  final String id; // ID unik untuk setiap kebiasaan
  final String name; // Nama kebiasaan (misal: "Bawa Tumbler", "Pisahkan Sampah")
  final String description; // Deskripsi singkat kebiasaan
  final bool isCompleted; // Status apakah kebiasaan ini sudah dilakukan hari ini
  final DateTime date; // Tanggal kebiasaan ini dicatat

  Habit({
    required this.id,
    required this.name,
    required this.description,
    this.isCompleted = false, // Defaultnya belum selesai
    required this.date,
  });

  // Method opsional: untuk membuat Habit baru dengan status isCompleted yang diubah
  Habit copyWith({
    String? id,
    String? name,
    String? description,
    bool? isCompleted,
    DateTime? date,
  }) {
    return Habit(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      date: date ?? this.date,
    );
  }
}