import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../domain/triangle_math_engine.dart';

import 'models/triangle_math_question.dart';
import 'models/triangle_math_result.dart';

import 'triangle_math_end_screen.dart';

import '../widgets/answer_row.dart';
import '../widgets/progress_indicator.dart';
import '../widgets/timer_bar.dart';
import '../widgets/triangle_display.dart';

import '../../../../shared/providers/progress_provider.dart';
import '../../../../shared/providers/xp_provider.dart';

class TriangleMathScreen extends StatefulWidget {
  final int level;

  const TriangleMathScreen({
    super.key,
    required this.level,
  });

  @override
  State<TriangleMathScreen> createState() =>
      _TriangleMathScreenState();
}

class _TriangleMathScreenState
    extends State<TriangleMathScreen> {
  late TriangleMathEngine engine;

  late List<TriangleMathQuestion> questions;

  late final AudioPlayer _audioPlayer;

  Timer? _uiTimer;

  int currentIndex = 0;

  int score = 0;

  int totalTime = 0;

  bool _answered = false;

  bool _processingQuestion = false;

  int? selectedAnswer;

  List<TriangleMathResult> results = [];
  
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();

    _audioPlayer = AudioPlayer()
  ..setPlayerMode(PlayerMode.lowLatency);
    engine = TriangleMathEngine();

    questions = List.generate(
      5,
      (_) => engine.generateQuestion(
        widget.level,
      ),
    );

    _startQuestion();

    // UI refresh timer only
    _uiTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        if (mounted) {
          setState(() {});
        }
      },
    );
  }

  void _startQuestion() {
    _answered = false;

    _processingQuestion = false;

    selectedAnswer = null;

    totalTime = _getQuestionTime();

    engine.startTimer(
      totalTime,
      () {
        if (!mounted) return;

        _handleTimeout();
      },
    );

    setState(() {});
  }

  int _getQuestionTime() {
    switch (widget.level) {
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

  Future<void> _playSound(
    bool isCorrect,
  ) async {
    try {
      await _audioPlayer.stop();

      await _audioPlayer.play(
        AssetSource(
          isCorrect
              ? 'sounds/correct.mp3'
              : 'sounds/wrong.mp3',
        ),
        volume: 1,
      );
    } catch (e) {
      debugPrint(
        "Audio Error: $e",
      );
    }
  }
  
  void _selectAnswer(int answer) {
    if (_answered ||
        engine.isTimeUp ||
        _processingQuestion) {
      return;
    }

    _processingQuestion = true;

    engine.stopTimer();

    final question =
        questions[currentIndex];

    final isCorrect =
        answer == question.correctAnswer;

    setState(() {
      _answered = true;

      selectedAnswer = answer;

      if (isCorrect) {
        score++;
      }
    });

    unawaited(
  _playSound(isCorrect),
);

    results.add(
      TriangleMathResult(
        totalQuestions: 1,
        correctAnswers:
            isCorrect ? 1 : 0,
        wrongAnswers:
            isCorrect ? 0 : 1,
        score: isCorrect ? 1 : 0,
        accuracy:
            isCorrect ? 100 : 0,
      ),
    );

    Future.delayed(
      const Duration(milliseconds: 800),
      () {
        if (!mounted) return;

        _nextQuestion();
      },
    );
  }

  void _handleTimeout() {
    if (_answered ||
        _processingQuestion) {
      return;
    }

    _processingQuestion = true;

    final question =
        questions[currentIndex];

    setState(() {
      _answered = true;
    });

    unawaited(
  _playSound(false),
);

    results.add(
      TriangleMathResult(
        totalQuestions: 1,
        correctAnswers: 0,
        wrongAnswers: 1,
        score: 0,
        accuracy: 0,
      ),
    );

    debugPrint(
      "Correct Answer: ${question.correctAnswer}",
    );

    Future.delayed(
      const Duration(milliseconds: 800),
      () {
        if (!mounted) return;

        _nextQuestion();
      },
    );
  }

  void _nextQuestion() {
    engine.stopTimer();

    if (currentIndex >= questions.length - 1) {

      setState(() {
        currentIndex = questions.length;
      });

      Future.microtask(() {
        if (!mounted) return;

        _goToEndScreen();
      });

      return;
    }

    setState(() {
      currentIndex++;
    });

    _startQuestion();
  }
  void _goToEndScreen() {
    if (_isNavigating || !mounted) return;

    _isNavigating = true;

    final xp = score * 2;

    final endScreen = TriangleMathEndScreen(
      score: score,
      total: questions.length,
      level: widget.level,
    );

    Navigator.of(context)
        .pushReplacement(
      MaterialPageRoute(
        builder: (_) => endScreen,
      ),
    )
        .then((_) {
      if (!mounted) return;

      context.read<XPProvider>().addXP(
        amount: xp,
        gameId: "triangle_math",
      );

      context
          .read<ProgressProvider>()
          .recordGameResult(
            xp: xp,
            brainCategory:
                "Processing Speed",
          );
    });
  }
  @override
  void dispose() {
    _uiTimer?.cancel();

    engine.stopTimer();

    _audioPlayer.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    if (currentIndex >= questions.length) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final question =
        questions[currentIndex];

    final progress =
        (currentIndex + 1) /
            questions.length;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFF9800),
              Color(0xFFFF5722),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Padding(
                padding:
                    const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [
                    AppProgressIndicator(
                      progress: progress,
                    ),

                    const SizedBox(
                      height: 12,
                    ),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                      children: [
                        Text(
                          "Level ${widget.level} • ${currentIndex + 1}/${questions.length}",
                          style:
                              const TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight
                                    .bold,
                            color:
                                Colors.white,
                          ),
                        ),
                        Text(
                          "${engine.remainingSeconds}s",
                          style:
                              const TextStyle(
                            color:
                                Colors.white,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                      height: 8,
                    ),

                    TimerBar(
                      remainingSeconds:
                          engine
                              .remainingSeconds,
                      totalSeconds:
                          totalTime,
                    ),

                    const SizedBox(
                      height: 8,
                    ),

                    const Text(
                      "Apply operations and add results",
                      style: TextStyle(
                        color:
                            Colors.white70,
                      ),
                    ),

                    const SizedBox(
                      height: 60,
                    ),

                    const Center(
                      child: Text(
                        "Solve the Triangle",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight:
                              FontWeight
                                  .w900,
                          color:
                              Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 30,
                    ),

                    TriangleDisplay(
                      question: question,
                    ),

                    const SizedBox(
                      height: 40,
                    ),

                    AnswerRow(
                      options:
                          question.options,
                      onSelected:
                          _selectAnswer,
                    ),

                    const Spacer(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}