import 'wcst_card.dart';
import 'wcst_result.dart';

class WCSTTrial {
  final WCSTCard target;
  final List<WCSTCard> choiceCards;
  final int correctIndex;

  WCSTTrial({
    required this.target,
    required this.choiceCards,
    required this.correctIndex,
  });

  /// Compatibility method for UI code expecting `trial.evaluate()`
  WCSTResult evaluate({
    required int selectedIndex,
    required int reactionTime,
    required dynamic currentRule,    // Accept enum or int
    required dynamic previousRule,   // Accept enum or int
  }) {
    final correct = selectedIndex == correctIndex;

    final perseverativeError =
        !correct && currentRule == previousRule;

    return WCSTResult(
      correct: correct,
      perseverativeError: perseverativeError,
      reactionTime: reactionTime,
      currentRule: currentRule.toString(),   
    );
  }
}