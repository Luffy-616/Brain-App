import 'package:flutter/material.dart';
import '../presentation/models/wcst_card.dart';
import 'wcst_card_widget.dart';

class WCSTChoiceRow extends StatelessWidget {
  final List<WCSTCard> cards;
  final int? selectedIndex;
  final bool showResult;
  final List<bool> correctness;
  final Function(int) onTap;

  const WCSTChoiceRow({
    super.key,
    required this.cards,
    required this.onTap,
    this.selectedIndex,
    this.showResult = false,
    this.correctness = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(cards.length, (i) {
        return WCSTCardWidget(
          card: cards[i],
          isSelected: selectedIndex == i,
          showResult: showResult,
          isCorrect: correctness.isNotEmpty
              ? correctness[i]
              : false,
          onTap: () => onTap(i),
        );
      }),
    );
  }
}