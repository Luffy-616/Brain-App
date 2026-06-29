import 'package:flutter/material.dart';
import '../presentation/models/wcst_card.dart';
import 'wcst_card_widget.dart';

class WCSTTargetCard extends StatelessWidget {
  final WCSTCard card;

  const WCSTTargetCard({
    super.key,
    required this.card,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "TARGET CARD",
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        WCSTCardWidget(
          card: card,
          isTarget: true,
        ),
      ],
    );
  }
}