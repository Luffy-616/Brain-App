import 'package:flutter/material.dart';

class ArithmeticTimerBar extends StatelessWidget {
  final int remaining;
  final int total;

  const ArithmeticTimerBar({
    super.key,
    required this.remaining,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LinearProgressIndicator(
          value: remaining / total,
        ),
        const SizedBox(height: 6),
        Text(
          '$remaining sec',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}