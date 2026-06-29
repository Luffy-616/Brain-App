class TriangleMathQuestion {
  final int topNumber;
  final int leftBottomNumber;
  final int rightBottomNumber;

  final String leftOperation;
  final String rightOperation;

  final List<int> options;

  final int correctAnswer;

  TriangleMathQuestion({
    required this.topNumber,
    required this.leftBottomNumber,
    required this.rightBottomNumber,
    required this.leftOperation,
    required this.rightOperation,
    required this.options,
    required this.correctAnswer,
  });
}