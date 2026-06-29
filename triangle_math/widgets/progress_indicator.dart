// progress_indicator.dart

import 'package:flutter/material.dart';

class AppProgressIndicator
    extends StatelessWidget {
  final double progress;

  const AppProgressIndicator({
    super.key,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      value: progress,
      minHeight: 10,
      borderRadius:
          BorderRadius.circular(20),
      backgroundColor: Colors.white30,
      valueColor:
          const AlwaysStoppedAnimation<Color>(
        Colors.white,
      ),
    );
  }
}