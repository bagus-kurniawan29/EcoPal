// lib/screens/challenge_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // <<< TAMBAHKAN INI
import 'package:ecopal/providers/challenge_provider.dart'; // <<< TAMBAHKAN INI
import 'package:ecopal/models/challenge.dart'; // <<< TAMBAHKAN INI

class ChallengeScreen extends StatelessWidget {
  const ChallengeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tantangan EcoPal'),
        backgroundColor: Colors.green[700],
        elevation: 0,
      ),
      body: Consumer<ChallengeProvider>( // Kita pakai Consumer untuk ChallengeProvider
        builder: (context, challengeProvider, child) {
          final List<Challenge> challenges = challengeProvider.challenges;

          if (challenges.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.emoji_events,
                    size: 80,
                    color: Colors.orange,
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Belum ada tantangan aktif.',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Tetap semangat menjaga lingkungan!',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: challenges.length,
            itemBuilder: (context, index) {
              final challenge = challenges[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8.0),
                elevation: 2,
                color: challenge.isCompleted ? Colors.green[50] : Colors.white, // Warna card jika selesai
                child: ListTile(
                  leading: Checkbox(
                    value: challenge.isCompleted,
                    onChanged: (bool? newValue) {
                      challengeProvider.toggleChallengeCompletion(challenge.id);
                    },
                    activeColor: Colors.green,
                  ),
                  title: Text(
                    challenge.title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      decoration: challenge.isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      color: challenge.isCompleted ? Colors.grey : Colors.black87,
                    ),
                  ),
                  subtitle: Text(
                    '${challenge.description}\nPoin: ${challenge.points}',
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      color: challenge.isCompleted ? Colors.grey[600] : Colors.grey[700],
                    ),
                  ),
                  trailing: Icon(
                    challenge.isCompleted ? Icons.check_circle : Icons.hourglass_empty,
                    color: challenge.isCompleted ? Colors.green : challenge.color,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}