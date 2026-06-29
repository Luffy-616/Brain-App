import 'package:flutter/material.dart';

class OSpanTimerBar extends StatelessWidget {
  final int remaining;
  final int total;

  const OSpanTimerBar({
    super.key,
    required this.remaining,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      value: remaining / total,
      backgroundColor: Colors.white24,
      valueColor:
          const AlwaysStoppedAnimation<Color>(
        Colors.orange,
      ),
    );
  }
}