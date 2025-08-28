// lib/widgets/challenge_item.dart

import 'package:flutter/material.dart';
import 'package:ecopal/models/challenge.dart'; // Pastikan path-nya benar

class ChallengeItem extends StatelessWidget {
  final Challenge challenge;
  final Function(String) onToggleCompletion; // Callback untuk mengubah status

  const ChallengeItem({
    super.key,
    required this.challenge,
    required this.onToggleCompletion,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      elevation: 2,
      color: challenge.isCompleted ? Colors.green[50] : Colors.white,
      child: ListTile(
        leading: Checkbox(
          value: challenge.isCompleted,
          onChanged: (bool? newValue) {
            onToggleCompletion(challenge.id); // Panggil callback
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
  }
}