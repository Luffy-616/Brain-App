class ArithmeticQuestion {
  final String question;
  final int correctAnswer;
  final List<int> options;

  const ArithmeticQuestion({
    required this.question,
    required this.correctAnswer,
    required this.options,
  });

  ArithmeticQuestion copyWith({
    String? question,
    int? correctAnswer,
    List<int>? options,
  }) {
    return ArithmeticQuestion(
      question: question ?? this.question,
      correctAnswer: correctAnswer ?? this.correctAnswer,
      options: options ?? this.options,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'question': question,
      'correctAnswer': correctAnswer,
      'options': options,
    };
  }

  factory ArithmeticQuestion.fromJson(
    Map<String, dynamic> json,
  ) {
    return ArithmeticQuestion(
      question: json['question'] as String,
      correctAnswer: json['correctAnswer'] as int,
      options: List<int>.from(json['options'] as List),
    );
  }
}