import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';

import 'ospan_screen.dart';

class OSpanEndScreen extends StatefulWidget {
  final int level;
  final int score;
  final int totalWords;
  final int timeTaken;

  const OSpanEndScreen({
    super.key,
    required this.level,
    required this.score,
    required this.totalWords,
    required this.timeTaken,
  });

  @override
  State<OSpanEndScreen> createState() =>
      _OSpanEndScreenState();
}

class _OSpanEndScreenState
    extends State<OSpanEndScreen>
    with SingleTickerProviderStateMixin {
  late ConfettiController _confettiController;

  double get accuracy =>
      widget.totalWords == 0
          ? 0
          : widget.score / widget.totalWords;

  int get xpEarned => widget.score * 5;

  @override
  void initState() {
    super.initState();

    _confettiController = ConfettiController(
      duration: const Duration(seconds: 4),
    );

    _confettiController.play();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  int _calculateStars() {
    if (accuracy >= 0.85) return 3;
    if (accuracy >= 0.60) return 2;
    return 1;
  }

  void _playAgain() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => OSpanScreen(
          level: widget.level,
        ),
      ),
    );
  }

  void _exit() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final stars = _calculateStars();

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        body: Stack(
          children: [
            Container(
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
            ),

            Positioned.fill(
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Padding(
                    padding:
                        const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 30,
                        ),

                        const Text(
                          "Memory Test Complete!",
                          textAlign:
                              TextAlign.center,
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight:
                                FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        Text(
                          "Level ${widget.level}",
                          style:
                              const TextStyle(
                            color:
                                Colors.white70,
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                          height: 25,
                        ),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .center,
                          children:
                              List.generate(
                            3,
                            (i) => Icon(
                              i < stars
                                  ? Icons.star
                                  : Icons
                                      .star_border,
                              color:
                                  Colors.white,
                              size: 34,
                            ),
                          ),
                        ),

                        const SizedBox(
                          height: 25,
                        ),

                        Text(
                          "+$xpEarned XP",
                          style:
                              const TextStyle(
                            fontSize: 30,
                            fontWeight:
                                FontWeight.w900,
                            color:
                                Colors.white,
                          ),
                        ),

                        const SizedBox(
                          height: 30,
                        ),

                        _StatCard(
                          title:
                              "Correct Words",
                          value:
                              "${widget.score}",
                        ),

                        _StatCard(
                          title:
                              "Total Words",
                          value:
                              "${widget.totalWords}",
                        ),

                        _StatCard(
                          title: "Accuracy",
                          value:
                              "${(accuracy * 100).toStringAsFixed(0)}%",
                        ),

                        _StatCard(
                          title:
                              "Time Used",
                          value:
                              "${widget.timeTaken}s",
                        ),

                        const SizedBox(
                          height: 30,
                        ),

                        SizedBox(
                          width:
                              double.infinity,
                          height: 55,
                          child:
                              ElevatedButton(
                            onPressed:
                                _playAgain,
                            style:
                                ElevatedButton.styleFrom(
                              backgroundColor:
                                  Colors
                                      .white,
                              foregroundColor:
                                  const Color(
                                0xFF512DA8,
                              ),
                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                  16,
                                ),
                              ),
                            ),
                            child:
                                const Text(
                              "Play Again",
                              style:
                                  TextStyle(
                                fontSize:
                                    18,
                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(
                          height: 12,
                        ),

                        TextButton(
                          onPressed:
                              _exit,
                          child:
                              const Text(
                            "Back",
                            style:
                                TextStyle(
                              color: Colors
                                  .white,
                              fontWeight:
                                  FontWeight
                                      .w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            Align(
              alignment:
                  Alignment.topCenter,
              child: ConfettiWidget(
                confettiController:
                    _confettiController,
                blastDirectionality:
                    BlastDirectionality
                        .explosive,
                emissionFrequency:
                    0.05,
                numberOfParticles:
                    20,
                gravity: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;

  const _StatCard({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin:
          const EdgeInsets.symmetric(
        vertical: 6,
      ),
      padding:
          const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color:
            Colors.white.withOpacity(
          0.12,
        ),
        borderRadius:
            BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white24,
        ),
      ),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment
                .spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight:
                  FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight:
                  FontWeight.w900,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}