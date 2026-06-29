class ArithmeticLevel {
  final int level;
  final String title;
  final int durationSeconds;

  const ArithmeticLevel({
    required this.level,
    required this.title,
    required this.durationSeconds,
  });

  factory ArithmeticLevel.level1() {
    return const ArithmeticLevel(
      level: 1,
      title: 'Addition',
      durationSeconds: 90,
    );
  }

  factory ArithmeticLevel.level2() {
    return const ArithmeticLevel(
      level: 2,
      title: 'Subtraction',
      durationSeconds: 75,
    );
  }

  factory ArithmeticLevel.level3() {
    return const ArithmeticLevel(
      level: 3,
      title: 'Multiplication',
      durationSeconds: 60,
    );
  }

  factory ArithmeticLevel.level4() {
    return const ArithmeticLevel(
      level: 4,
      title: 'Mixed Operations',
      durationSeconds: 45,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'level': level,
      'title': title,
      'durationSeconds': durationSeconds,
    };
  }

  factory ArithmeticLevel.fromJson(
    Map<String, dynamic> json,
  ) {
    return ArithmeticLevel(
      level: json['level'] as int,
      title: json['title'] as String,
      durationSeconds: json['durationSeconds'] as int,
    );
  }
}