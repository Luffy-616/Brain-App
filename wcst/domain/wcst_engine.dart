import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../presentation/models/wcst_card.dart';
import '../presentation/models/wcst_trial.dart';

enum WCSTRule {
  color,
  shape,
  number,
}

class WCSTEngine {
  final Random _random = Random();

  // Level (UI requires this!)
  final int level;

  WCSTEngine({required this.level}) {
    generateNextTrial();
  }

  // Timer system (kept from your original engine)
  Timer? _timer;
  int remainingSeconds = 0;
  bool isTimeUp = false;

  // Game state
  int currentTrialNumber = 0;
  int correctStreak = 0;
  int perseverativeErrors = 0;

  WCSTRule currentRule = WCSTRule.color;
  WCSTRule? previousRule;

  // Colors & shapes
  final List<Color> colors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.yellow,
  ];

  final List<String> shapes = [
    'triangle',
    'circle',
    'square',
    'diamond',
  ];

  // The UI expects:
  // engine.currentTrial
  late WCSTTrial currentTrial;

  // ---------------------------------------------------------------------------
  // TIMER
  // ---------------------------------------------------------------------------

  void startTimer(int seconds, VoidCallback onTimeUp) {
    stopTimer();

    remainingSeconds = seconds;
    isTimeUp = false;

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        remainingSeconds--;

        if (remainingSeconds <= 0) {
          timer.cancel();
          isTimeUp = true;
          onTimeUp();
        }
      },
    );
  }

  void stopTimer() {
    _timer?.cancel();
  }

  // ---------------------------------------------------------------------------
  // RULE SHIFT
  // ---------------------------------------------------------------------------

  void shiftRule() {
    previousRule = currentRule;

    switch (currentRule) {
      case WCSTRule.color:
        currentRule = WCSTRule.shape;
        break;
      case WCSTRule.shape:
        currentRule = WCSTRule.number;
        break;
      case WCSTRule.number:
        currentRule = WCSTRule.color;
        break;
    }

    correctStreak = 0;
  }

  // ---------------------------------------------------------------------------
  // GENERATE TRIAL (internal)
  // ---------------------------------------------------------------------------

  WCSTTrial _generateTrial() {
    final target = WCSTCard(
      shape: shapes[_random.nextInt(shapes.length)],
      color: colors[_random.nextInt(colors.length)],
      count: _random.nextInt(4) + 1,
    );

    // Matching cards
    final colorMatch = WCSTCard(
      shape: _differentShape(target.shape),
      color: target.color,
      count: _differentCount(target.count),
    );

    final shapeMatch = WCSTCard(
      shape: target.shape,
      color: _differentColor(target.color),
      count: _differentCount(target.count),
    );

    final numberMatch = WCSTCard(
      shape: _differentShape(target.shape),
      color: _differentColor(target.color),
      count: target.count,
    );

    final randomCard = WCSTCard(
      shape: _differentShape(target.shape),
      color: _differentColor(target.color),
      count: _differentCount(target.count),
    );

    final choices = [
      colorMatch,
      shapeMatch,
      numberMatch,
      randomCard,
    ]..shuffle();

    // Determine correct index based on current rule
    int correctIndex = switch (currentRule) {
      WCSTRule.color => choices.indexOf(colorMatch),
      WCSTRule.shape => choices.indexOf(shapeMatch),
      WCSTRule.number => choices.indexOf(numberMatch),
    };

    return WCSTTrial(
      target: target,
      choiceCards: choices,
      correctIndex: correctIndex,
    );
  }

  // ---------------------------------------------------------------------------
  // PUBLIC: generateNextTrial (UI expects this)
  // ---------------------------------------------------------------------------

  void generateNextTrial() {
    currentTrial = _generateTrial();
  }

  // ---------------------------------------------------------------------------
  // PUBLIC: checkMatch (UI expects WCSTEngine.checkMatch(card))
  // ---------------------------------------------------------------------------

  bool checkMatch(WCSTCard selectedCard) {
    final correctCard =
        currentTrial.choiceCards[currentTrial.correctIndex];

    final isCorrect = selectedCard == correctCard;

    if (isCorrect) {
      correctStreak++;
      if (correctStreak >= 10) {
        shiftRule();
      }
    } else {
      correctStreak = 0;
      _checkPerseveration(selectedCard);
    }

    currentTrialNumber++;
    return isCorrect;
  }

  // ---------------------------------------------------------------------------
  // PUBLIC: isPerseverativeError (UI expects this)
  // ---------------------------------------------------------------------------

  bool isPerseverativeError(WCSTCard selected) {
    if (previousRule == null) return false;

    final target = currentTrial.target;

    switch (previousRule!) {
      case WCSTRule.color:
        return selected.color == target.color;
      case WCSTRule.shape:
        return selected.shape == target.shape;
      case WCSTRule.number:
        return selected.count == target.count;
    }
  }

  // ---------------------------------------------------------------------------
  // INTERNAL: count perseverative errors
  // ---------------------------------------------------------------------------

  void _checkPerseveration(WCSTCard selected) {
    if (isPerseverativeError(selected)) {
      perseverativeErrors++;
    }
  }

  // ---------------------------------------------------------------------------
  // HELPER FUNCTIONS
  // ---------------------------------------------------------------------------

  String _differentShape(String current) {
    final available = shapes.where((s) => s != current).toList();
    return available[_random.nextInt(available.length)];
  }

  Color _differentColor(Color current) {
    final available = colors.where((c) => c != current).toList();
    return available[_random.nextInt(available.length)];
  }

  int _differentCount(int current) {
    int newCount = current;
    while (newCount == current) {
      newCount = _random.nextInt(4) + 1;
    }
    return newCount;
  }

  // ---------------------------------------------------------------------------
  // LEVEL TIMER VALUES
  // ---------------------------------------------------------------------------

  int getTimeLimit(int level) {
    switch (level) {
      case 1:
        return 12;
      case 2:
        return 10;
      case 3:
        return 8;
      case 4:
        return 7;
      case 5:
        return 5;
      default:
        return 10;
    }
  }

  // ---------------------------------------------------------------------------
  // DISPOSE
  // ---------------------------------------------------------------------------

  void dispose() {
    stopTimer();
  }
}