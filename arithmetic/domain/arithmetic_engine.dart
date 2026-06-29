import 'dart:math';

import '../presentation/models/arithmetic_level.dart';
import '../presentation/models/arithmetic_question.dart';
import '../presentation/models/arithmetic_result.dart';

class ArithmeticEngine {
  static const int questionsPerLevel = 25;

  static final Random _randomGenerator = Random();

  static ArithmeticLevel getLevel(int level) {
    switch (level) {
      case 1:
        return const ArithmeticLevel(
          level: 1,
          title: 'Addition',
          durationSeconds: 90,
        );

      case 2:
        return const ArithmeticLevel(
          level: 2,
          title: 'Subtraction',
          durationSeconds: 75,
        );

      case 3:
        return const ArithmeticLevel(
          level: 3,
          title: 'Multiplication',
          durationSeconds: 60,
        );

      default:
        return const ArithmeticLevel(
          level: 4,
          title: 'Mixed Operations',
          durationSeconds: 45,
        );
    }
  }

  // --------------------------------------------------
  // GENERATE 25 UNIQUE QUESTIONS
  // --------------------------------------------------

  static List<ArithmeticQuestion> generateQuestions(
    int level,
  ) {
    final questions = <ArithmeticQuestion>[];

    while (questions.length < questionsPerLevel) {
      final q = generateQuestion(level);

      final exists = questions.any(
        (e) => e.question == q.question,
      );

      if (!exists) {
        questions.add(q);
      }
    }

    return questions;
  }

  // --------------------------------------------------
  // GENERATE QUESTION
  // --------------------------------------------------

  static ArithmeticQuestion generateQuestion(
    int level,
  ) {
    switch (level) {
      case 1:
        return _additionQuestion();

      case 2:
        return _subtractionQuestion();

      case 3:
        return _multiplicationQuestion();

      default:
        final operation = _random(0, 2);

        switch (operation) {
          case 0:
            return _additionQuestion();

          case 1:
            return _subtractionQuestion();

          default:
            return _multiplicationQuestion();
        }
    }
  }

  // --------------------------------------------------
  // ADDITION
  // --------------------------------------------------

  static ArithmeticQuestion _additionQuestion() {
    final a = _random(1, 50);
    final b = _random(1, 50);

    final answer = a + b;

    return ArithmeticQuestion(
      question: '$a + $b = ?',
      correctAnswer: answer,
      options: _generateOptions(answer),
    );
  }

  // --------------------------------------------------
  // SUBTRACTION
  // --------------------------------------------------

  static ArithmeticQuestion _subtractionQuestion() {
    final a = _random(20, 99);
    final b = _random(1, a);

    final answer = a - b;

    return ArithmeticQuestion(
      question: '$a - $b = ?',
      correctAnswer: answer,
      options: _generateOptions(answer),
    );
  }

  // --------------------------------------------------
  // MULTIPLICATION
  // --------------------------------------------------

  static ArithmeticQuestion _multiplicationQuestion() {
    final a = _random(2, 12);
    final b = _random(2, 12);

    final answer = a * b;

    return ArithmeticQuestion(
      question: '$a × $b = ?',
      correctAnswer: answer,
      options: _generateOptions(answer),
    );
  }

  // --------------------------------------------------
  // OPTIONS
  // --------------------------------------------------

  static List<int> _generateOptions(
    int correct,
  ) {
    final options = <int>[correct];

    while (options.length < 3) {
      int offset;

      do {
        offset = _random(-15, 15);
      } while (offset == 0);

      final value = correct + offset;

      if (value < 0) continue;

      if (!options.contains(value)) {
        options.add(value);
      }
    }

    options.shuffle(_randomGenerator);

    return options;
  }

  // --------------------------------------------------
  // RANDOM NUMBER
  // --------------------------------------------------

  static int _random(int min, int max) {
    return min +
        _randomGenerator.nextInt(
          max - min + 1,
        );
  }

  // --------------------------------------------------
  // RESULT
  // --------------------------------------------------

  static ArithmeticResult calculateResult({
    required int level,
    required int attempted,
    required int correct,
    required int timeTaken,
  }) {
    final double accuracy =
        attempted == 0
            ? 0.0
            : (correct / attempted) * 100.0;

    return ArithmeticResult(
      level: level,
      attempted: attempted,
      correct: correct,
      accuracy: accuracy,
      timeTaken: timeTaken,
      timestamp: DateTime.now(),
    );
  }
}