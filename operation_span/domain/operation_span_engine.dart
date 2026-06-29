import 'dart:math';

import '../presentation/models/ospan_item.dart';
import '../presentation/models/ospan_level.dart';
import '../presentation/models/ospan_result.dart';

class OperationSpanEngine {
  static final Random _random = Random();

  static const List<String> _words = [
    'DOG',
    'TREE',
    'HOUSE',
    'APPLE',
    'RIVER',
    'STONE',
    'CLOCK',
    'FLOWER',
    'MOUNTAIN',
    'CHAIR',
    'BOOK',
    'CANDLE',
    'WINDOW',
    'BOTTLE',
    'GARDEN',
    'BRIDGE',
  ];

  static OSpanLevel getLevel(int level) {
    switch (level) {
      case 1:
        return const OSpanLevel(
          level: 1,
          pairCount: 2,
          recallSeconds: 10,
        );

      case 2:
        return const OSpanLevel(
          level: 2,
          pairCount: 3,
          recallSeconds: 15,
        );

      default:
        return const OSpanLevel(
          level: 3,
          pairCount: 4,
          recallSeconds: 20,
        );
    }
  }

  static List<OSpanItem> generateItems(int level) {
    final pairCount = getLevel(level).pairCount;

    final usedWords = <String>{};
    final items = <OSpanItem>[];

    while (items.length < pairCount) {
      final word =
          _words[_random.nextInt(_words.length)];

      if (usedWords.contains(word)) continue;

      usedWords.add(word);

      items.add(
        OSpanItem(
          mathProblem: _generateMath(),
          word: word,
        ),
      );
    }

    return items;
  }

  static String _generateMath() {
    final op = _random.nextInt(3);

    final a = _random.nextInt(9) + 1;
    final b = _random.nextInt(9) + 1;

    switch (op) {
      case 0:
        return '$a + $b = ?';

      case 1:
        return '${a + b} - $b = ?';

      default:
        return '$a × $b = ?';
    }
  }

  static int scoreRecall({
    required List<String> correctWords,
    required List<String> userWords,
  }) {
    int score = 0;

    for (int i = 0; i < correctWords.length; i++) {
      if (i >= userWords.length) continue;

      if (correctWords[i] == userWords[i]) {
        score++;
      }
    }

    return score;
  }

  static OSpanResult createResult({
    required int level,
    required int score,
    required int totalWords,
    required int timeTaken,
  }) {
    final double accuracy =
        totalWords == 0 ? 0 : (score / totalWords) * 100;

    return OSpanResult(
      level: level,
      totalWords: totalWords,
      correctWords: score,
      accuracy: accuracy,
      timeTaken: timeTaken,
    );
  }
}