// lib/models/tip.dart

class Tip {
  final String id;
  final String title;
  final String content; // Isi tips
  final String category; // Kategori tips (misal: "Energi", "Daur Ulang", "Air")

  Tip({
    required this.id,
    required this.title,
    required this.content,
    this.category = 'Umum', // Default kategori
  });
}