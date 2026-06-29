import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import '../presentation/models/triangle_math_question.dart';

class TriangleMathEngine {
  final Random _random = Random();


  Timer? _timer;

  int remainingSeconds = 0;

  bool isTimeUp = false;

  void startTimer(
    int seconds,
    VoidCallback onTimeUp,
  ) {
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

  int getTimeLimit(int level) {
    switch (level) {
      case 1:
        return 10;

      case 2:
        return 9;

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

  TriangleMathQuestion generateQuestion(
    int level,
  ) {
    int top = _generateNumber(level);

    int left = _generateNumber(level);

    int right = _generateNumber(level);

    String leftOperation =
        _getLeftOperation(level);

    String rightOperation =
        _getRightOperation(level);

    int correctAnswer =
        _calculateFinalAnswer(
      top,
      left,
      right,
      leftOperation,
      rightOperation,
    );

    List<int> options =
        _generateOptions(correctAnswer);

    return TriangleMathQuestion(
      topNumber: top,
      leftBottomNumber: left,
      rightBottomNumber: right,
      leftOperation: leftOperation,
      rightOperation: rightOperation,
      options: options..shuffle(),
      correctAnswer: correctAnswer,
    );
  }

  int _generateNumber(int level) {
    switch (level) {
      case 5:
        return _random.nextInt(21) - 10;

      default:
        return _random.nextInt(9) + 1;
    }
  }

  String _getLeftOperation(
    int level,
  ) {
    switch (level) {
      case 1:
        return '+';

      case 2:
        return '-';

      case 3:
        return '×';

      case 4:
        return '÷';

      case 5:
        return _randomOperation();

      default:
        return '+';
    }
  }

  String _getRightOperation(
    int level,
  ) {
    switch (level) {
      case 1:
        return '+';

      case 2:
        return '+';

      case 3:
        return '-';

      case 4:
        return '+';

      case 5:
        return _randomOperation();

      default:
        return '+';
    }
  }

  String _randomOperation() {
    List<String> operations = [
      '+',
      '-',
      '×',
    ];

    return operations[
        _random.nextInt(
          operations.length,
        )];
  }

  int _calculateFinalAnswer(
    int top,
    int left,
    int right,
    String leftOperation,
    String rightOperation,
  ) {
    int leftResult =
        _performOperation(
      top,
      left,
      leftOperation,
    );

    int rightResult =
        _performOperation(
      top,
      right,
      rightOperation,
    );

    return leftResult + rightResult;
  }

  int _performOperation(
    int a,
    int b,
    String operation,
  ) {
    switch (operation) {
      case '+':
        return a + b;

      case '-':
        return a - b;

      case '×':
        return a * b;

      case '÷':
        if (b == 0) return 0;

        return a ~/ b;

      default:
        return 0;
    }
  }

  List<int> _generateOptions(
    int correctAnswer,
  ) {
    Set<int> options = {
      correctAnswer,
    };

    while (options.length < 3) {
      int fakeAnswer =
          correctAnswer +
              (_random.nextInt(11) - 5);

      if (fakeAnswer != correctAnswer) {
        options.add(fakeAnswer);
      }
    }

    return options.toList();
  }
}