class ArithmeticResult {
  final int level;
  final int attempted;
  final int correct;
  final double accuracy;
  final int timeTaken;
  final DateTime timestamp;

  const ArithmeticResult({
    required this.level,
    required this.attempted,
    required this.correct,
    required this.accuracy,
    required this.timeTaken,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'level': level,
      'attempted': attempted,
      'correct': correct,
      'accuracy': accuracy,
      'timeTaken': timeTaken,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory ArithmeticResult.fromJson(
    Map<String, dynamic> json,
  ) {
    return ArithmeticResult(
      level: json['level'] as int,
      attempted: json['attempted'] as int,
      correct: json['correct'] as int,
      accuracy: (json['accuracy'] as num).toDouble(),
      timeTaken: json['timeTaken'] as int,
      timestamp: DateTime.parse(
        json['timestamp'] as String,
      ),
    );
  }

  ArithmeticResult copyWith({
    int? level,
    int? attempted,
    int? correct,
    double? accuracy,
    int? timeTaken,
    DateTime? timestamp,
  }) {
    return ArithmeticResult(
      level: level ?? this.level,
      attempted: attempted ?? this.attempted,
      correct: correct ?? this.correct,
      accuracy: accuracy ?? this.accuracy,
      timeTaken: timeTaken ?? this.timeTaken,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}