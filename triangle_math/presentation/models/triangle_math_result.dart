class TriangleMathResult {
  final int totalQuestions;
  final int correctAnswers;
  final int wrongAnswers;

  final int score;

  final double accuracy;

  TriangleMathResult({
    required this.totalQuestions,
    required this.correctAnswers,
    required this.wrongAnswers,
    required this.score,
    required this.accuracy,
  });

  factory TriangleMathResult.calculate({
    required int totalQuestions,
    required int correctAnswers,
  }) {
    int wrongAnswers = totalQuestions - correctAnswers;

    double accuracy = totalQuestions == 0
        ? 0
        : (correctAnswers / totalQuestions) * 100;

    return TriangleMathResult(
      totalQuestions: totalQuestions,
      correctAnswers: correctAnswers,
      wrongAnswers: wrongAnswers,
      score: correctAnswers,
      accuracy: accuracy,
    );
  }
}