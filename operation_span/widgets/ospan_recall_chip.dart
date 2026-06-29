import 'package:flutter/material.dart';

class OSpanRecallChip extends StatelessWidget {
  final String word;
  final VoidCallback onTap;

  const OSpanRecallChip({
    super.key,
    required this.word,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(word),
      onPressed: onTap,
    );
  }
}