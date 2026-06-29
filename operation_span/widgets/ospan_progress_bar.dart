import 'package:flutter/material.dart';

class OSpanProgressBar extends StatelessWidget {
  final double progress;

  const OSpanProgressBar({
    super.key,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      value: progress,
      backgroundColor: Colors.white24,
      valueColor:
          const AlwaysStoppedAnimation<Color>(
        Colors.white,
      ),
    );
  }
}