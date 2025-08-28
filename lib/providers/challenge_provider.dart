// lib/providers/challenge_provider.dart

import 'package:flutter/material.dart';
import 'package:ecopal/models/challenge.dart';

class ChallengeProvider with ChangeNotifier {
  final List<Challenge> _challenges = [
    Challenge(
      id: 'c1',
      title: 'Tantangan Tanpa Sedotan Plastik',
      description: 'Tidak menggunakan sedotan plastik selama seminggu penuh.',
      points: 50,
      color: Colors.lightBlue,
    ),
    Challenge(
      id: 'c2',
      title: 'Daur Ulang Botol Plastik',
      description: 'Kumpulkan dan daur ulang minimal 10 botol plastik.',
      points: 30,
      isCompleted: true,
      color: Colors.teal,
    ),
    Challenge(
      id: 'c3',
      title: 'Hemat Air Mandi',
      description: 'Mandi tidak lebih dari 5 menit selama 3 hari berturut-turut.',
      points: 40,
      color: Colors.orange,
    ),
  ];

  List<Challenge> get challenges {
    return [..._challenges];
  }

  // >>> TAMBAH INI UNTUK FITUR POIN TANTANGAN <<<
  int get totalChallengePoints {
    return _challenges.where((c) => c.isCompleted).fold(0, (sum, item) => sum + item.points);
  }
  // >>> AKHIR TAMBAH INI <<<

  void toggleChallengeCompletion(String challengeId) {
    final challengeIndex = _challenges.indexWhere((challenge) => challenge.id == challengeId);
    if (challengeIndex >= 0) {
      _challenges[challengeIndex] = _challenges[challengeIndex].copyWith(
        isCompleted: !_challenges[challengeIndex].isCompleted,
      );
      notifyListeners();
    }
  }
}