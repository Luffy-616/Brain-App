import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../shared/providers/xp_provider.dart';
import '../../../../shared/providers/progress_provider.dart';
import '../domain/arithmetic_engine.dart';
import '../presentation/models/arithmetic_question.dart';

import 'arithmetic_end_screen.dart';

class ArithmeticScreen extends StatefulWidget {
  final int level;

  const ArithmeticScreen({
    super.key,
    required this.level,
  });

  @override
  State<ArithmeticScreen> createState() =>
      _ArithmeticScreenState();
}

class _ArithmeticScreenState
    extends State<ArithmeticScreen> {
  late List<ArithmeticQuestion> questions;

  int currentIndex = 0;

  int correctAnswers = 0;
  int attemptedQuestions = 0;

  bool _answered = false;
  bool _isNavigating = false;

  int? selectedIndex;

  Timer? _timer;

  late int totalTime;
  late int remainingTime;

  @override
  void initState() {
    super.initState();

    questions =
        ArithmeticEngine.generateQuestions(
      widget.level,
    );

    totalTime = ArithmeticEngine
        .getLevel(widget.level)
        .durationSeconds;

    remainingTime = totalTime;

    _startTimer();
  }

  // --------------------------------------------------
  // TIMER
  // --------------------------------------------------

  void _startTimer() {
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (!mounted) return;

        if (remainingTime <= 1) {
          timer.cancel();
          _finishTest();
          return;
        }

        setState(() {
          remainingTime--;
        });
      },
    );
  }

  // --------------------------------------------------
  // SELECT ANSWER
  // --------------------------------------------------

  void _selectAnswer(int optionIndex) {
    if (_answered) return;

    _answered = true;

    final question =
        questions[currentIndex];

    final selected =
        question.options[optionIndex];

    attemptedQuestions++;

    if (selected ==
        question.correctAnswer) {
      correctAnswers++;
    }

    setState(() {
      selectedIndex = optionIndex;
    });

    Future.delayed(
      const Duration(milliseconds: 500),
      _nextQuestion,
    );
  }

  // --------------------------------------------------
  // NEXT QUESTION
  // --------------------------------------------------

  void _nextQuestion() {
    if (!mounted) return;

    if (currentIndex >= 24) {
      _finishTest();
      return;
    }

    setState(() {
      currentIndex++;
      selectedIndex = null;
      _answered = false;
    });
  }

  // --------------------------------------------------
  // FINISH
  // --------------------------------------------------

  void _finishTest() {
  if (_isNavigating || !mounted) return;

  _isNavigating = true;

  _timer?.cancel();

  final timeTaken = totalTime - remainingTime;

  // XP calculation (same pattern as other games)
  final xp = correctAnswers * 10;

  // Update XP
  context.read<XPProvider>().addXP(
    amount: xp,
    gameId: "arithmetic",
  );

  // Update Progress
  context.read<ProgressProvider>().recordGameResult(
    xp: xp,
    brainCategory: "Reasoning",
  );

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => ArithmeticEndScreen(
        level: widget.level,
        attempted: attemptedQuestions,
        correct: correctAnswers,
        timeTaken: timeTaken,
      ),
    ),
  );
}
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // --------------------------------------------------
  // UI
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final question =
        questions[currentIndex];

    final progress =
        ((currentIndex + 1) / 25)
            .clamp(0.0, 1.0);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF7B1FA2),
              Color(0xFF512DA8),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 12),

              // Progress
              Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                child:
                    LinearProgressIndicator(
                  value: progress,
                  backgroundColor:
                      Colors.white24,
                  valueColor:
                      const AlwaysStoppedAnimation(
                    Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Text(
                'Question ${currentIndex + 1}/25',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              // Timer
              Text(
                '$remainingTime sec',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const Spacer(),

              // Question Card
              Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.all(
                    28,
                  ),
                  decoration:
                      BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(
                      20,
                    ),
                  ),
                  child: Text(
                    question.question,
                    textAlign:
                        TextAlign.center,
                    style:
                        const TextStyle(
                      fontSize: 34,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              const Text(
                'Choose the Answer',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Options
              Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                child: Column(
                  children:
                      List.generate(
                    3,
                    (index) {
                      return Padding(
                        padding:
                            const EdgeInsets
                                .only(
                          bottom: 14,
                        ),
                        child:
                            GestureDetector(
                          onTap: () =>
                              _selectAnswer(
                            index,
                          ),
                          child:
                              Container(
                            width:
                                double
                                    .infinity,
                            padding:
                                const EdgeInsets
                                    .all(
                              18,
                            ),
                            decoration:
                                BoxDecoration(
                              border:
                                  Border.all(
                                color:
                                    selectedIndex ==
                                            index
                                        ? Colors
                                            .white
                                        : Colors
                                            .white38,
                                width:
                                    selectedIndex ==
                                            index
                                        ? 3
                                        : 1.5,
                              ),
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                16,
                              ),
                            ),
                            child: Text(
                              question
                                  .options[
                                      index]
                                  .toString(),
                              textAlign:
                                  TextAlign
                                      .center,
                              style:
                                  const TextStyle(
                                color:
                                    Colors
                                        .white,
                                fontSize:
                                    26,
                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}