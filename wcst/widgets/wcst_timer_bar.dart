import 'package:flutter/material.dart';

class WCSTTimerBar extends StatelessWidget {
  final int remaining;
  final int total;

  const WCSTTimerBar({
    super.key,
    required this.remaining,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final progress =
        total == 0 ? 0.0 : remaining / total;

    return Column(
      children: [
        LinearProgressIndicator(
          value: progress,
          minHeight: 6,
          backgroundColor: Colors.white24,
          valueColor:
              const AlwaysStoppedAnimation(
            Colors.amber,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "$remaining s",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}