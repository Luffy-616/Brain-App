import 'package:flutter/material.dart';

class ArithmeticProgressBar extends StatelessWidget {
  final int current;
  final int total;

  const ArithmeticProgressBar({
    super.key,
    required this.current,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final progress = current / total;

    return Column(
      children: [
        LinearProgressIndicator(
          value: progress,
        ),
        const SizedBox(height: 8),
        Text(
          'Question $current / $total',
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}