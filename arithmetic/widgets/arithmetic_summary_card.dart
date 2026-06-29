import 'package:flutter/material.dart';

class ArithmeticSummaryCard extends StatelessWidget {
  final int attempted;
  final int correct;
  final double accuracy;
  final int timeTaken;

  const ArithmeticSummaryCard({
    super.key,
    required this.attempted,
    required this.correct,
    required this.accuracy,
    required this.timeTaken,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _row(
              'Attempted',
              attempted.toString(),
            ),
            _row(
              'Correct',
              correct.toString(),
            ),
            _row(
              'Accuracy',
              '${accuracy.toStringAsFixed(1)}%',
            ),
            _row(
              'Time',
              '$timeTaken sec',
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 6,
      ),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}