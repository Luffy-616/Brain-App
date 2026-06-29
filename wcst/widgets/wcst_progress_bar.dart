import 'package:flutter/material.dart';

class WCSTProgressBar extends StatelessWidget {
  final double progress;

  const WCSTProgressBar({
    super.key,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      value: progress,
      minHeight: 10,
      backgroundColor: Colors.white24,
      valueColor:
          const AlwaysStoppedAnimation(Colors.white),
    );
  }
}