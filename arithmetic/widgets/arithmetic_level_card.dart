import 'package:flutter/material.dart';

class ArithmeticLevelCard extends StatelessWidget {
  final String title;
  final String difficulty;
  final int duration;
  final VoidCallback onTap;

  const ArithmeticLevelCard({
    super.key,
    required this.title,
    required this.difficulty,
    required this.duration,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(
          '$difficulty • $duration sec',
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
        ),
        onTap: onTap,
      ),
    );
  }
}