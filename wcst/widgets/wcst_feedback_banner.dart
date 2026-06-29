import 'package:flutter/material.dart';

class WCSTFeedbackBanner extends StatelessWidget {
  final bool isCorrect;

  const WCSTFeedbackBanner({
    super.key,
    required this.isCorrect,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isCorrect
            ? Colors.green.withOpacity(0.3)
            : Colors.red.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        isCorrect ? "Correct" : "Incorrect",
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}