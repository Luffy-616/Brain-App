class OSpanResult {
  final int level;
  final int totalWords;
  final int correctWords;
  final double accuracy;
  final int timeTaken;

  const OSpanResult({
    required this.level,
    required this.totalWords,
    required this.correctWords,
    required this.accuracy,
    required this.timeTaken,
  });
}