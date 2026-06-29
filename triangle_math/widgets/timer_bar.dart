// timer_bar.dart

import 'package:flutter/material.dart';

class TimerBar extends StatelessWidget {
  final int remainingSeconds;

  final int totalSeconds;

  const TimerBar({
    super.key,
    required this.remainingSeconds,
    required this.totalSeconds,
  });

  @override
  Widget build(BuildContext context) {
    final progress =
        remainingSeconds / totalSeconds;

    return ClipRRect(
      borderRadius:
          BorderRadius.circular(20),
      child: LinearProgressIndicator(
        value: progress,
        minHeight: 10,
        backgroundColor: Colors.white24,
        valueColor:
            const AlwaysStoppedAnimation<Color>(
          Colors.white,
        ),
      ),
    );
  }
}