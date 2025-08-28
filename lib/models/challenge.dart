// lib/models/challenge.dart

import 'package:flutter/material.dart'; // Untuk Color

class Challenge {
  final String id;
  final String title;
  final String description;
  final int points; // Poin yang didapat jika tantangan selesai
  final bool isCompleted; // Status apakah tantangan sudah selesai
  final Color color; // Warna untuk tampilan tantangan

  Challenge({
    required this.id,
    required this.title,
    required this.description,
    this.points = 10, // Default poin
    this.isCompleted = false,
    this.color = Colors.blueGrey, // Default warna
  });

  // Method untuk mengubah status isCompleted atau properti lainnya
  Challenge copyWith({
    String? id,
    String? title,
    String? description,
    int? points,
    bool? isCompleted,
    Color? color,
  }) {
    return Challenge(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      points: points ?? this.points,
      isCompleted: isCompleted ?? this.isCompleted,
      color: color ?? this.color,
    );
  }
}