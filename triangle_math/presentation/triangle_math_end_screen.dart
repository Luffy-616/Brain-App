import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';

import '../../../../shared/providers/game_audio_service.dart';

import 'triangle_math_level_selection_screen.dart';
import 'triangle_math_screen.dart';

class TriangleMathEndScreen
    extends StatefulWidget {
  final int score;
  final int total;
  final int level;

  const TriangleMathEndScreen({
    super.key,
    required this.score,
    required this.total,
    required this.level,
  });

  @override
  State<TriangleMathEndScreen> createState() =>
      _TriangleMathEndScreenState();
}

class _TriangleMathEndScreenState
    extends State<TriangleMathEndScreen>
    with SingleTickerProviderStateMixin {
  late ConfettiController _confettiController;

  late AnimationController _xpController;

  late Animation<int> _xpAnimation;

  late final GameAudioService _audioService;

  int get xpEarned => widget.score * 2;

  @override
  void initState() {
    super.initState();

    _confettiController =
        ConfettiController(
      duration: const Duration(seconds: 5),
    );

    _confettiController.play();

    _audioService = GameAudioService();
    _audioService.play();

    _xpController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    _xpAnimation = IntTween(
      begin: 0,
      end: xpEarned,
    ).animate(
      CurvedAnimation(
        parent: _xpController,
        curve: Curves.easeOut,
      ),
    );

    _xpController.forward();
  }

  @override
  void dispose() {
    _confettiController.dispose();

    _xpController.dispose();

    _audioService.dispose();

    super.dispose();
  }

  int _calculateStars() {
    final accuracy =
        widget.score / widget.total;

    if (accuracy >= 0.9) return 3;

    if (accuracy >= 0.6) return 2;

    return 1;
  }

  void _restart() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => TriangleMathScreen(
          level: widget.level,
        ),
      ),
    );
  }

  void _exit() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const TriangleMathLevelSelectionScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final stars = _calculateStars();

    final accuracy =
        ((widget.score / widget.total) * 100)
            .toStringAsFixed(0);

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        body: Stack(
          children: [
            Container(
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
                child: Padding(
                  padding:
                      const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const SizedBox(height: 32),

                      Text(
                        'Excellent Speed!',
                        style: theme
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                          fontWeight:
                              FontWeight.w900,
                          color: Colors.white,
                        ),
                        textAlign:
                            TextAlign.center,
                      ),

                      const SizedBox(height: 16),

                      Text(
                        'You completed Level ${widget.level}',
                        style: const TextStyle(
                          color: Colors.white70,
                        ),
                      ),

                      const SizedBox(height: 24),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment
                                .center,
                        children: List.generate(
                          3,
                          (index) => Icon(
                            index < stars
                                ? Icons.star
                                : Icons
                                    .star_border,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                      ),

                      const SizedBox(height: 32),

                      AnimatedBuilder(
                        animation:
                            _xpAnimation,
                        builder: (_, __) {
                          return Text(
                            "+${_xpAnimation.value} XP",
                            style:
                                const TextStyle(
                              fontSize: 32,
                              fontWeight:
                                  FontWeight
                                      .w900,
                              color:
                                  Colors.white,
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 32),

                      _StatCard(
                        label: 'Score',
                        value:
                            "${widget.score} / ${widget.total}",
                      ),

                      const SizedBox(height: 12),

                      _StatCard(
                        label: 'Accuracy',
                        value: "$accuracy%",
                      ),

                      const Spacer(),

                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: _restart,
                          style:
                              ElevatedButton
                                  .styleFrom(
                            backgroundColor:
                                Colors.black,
                            foregroundColor:
                                Colors.white,
                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          16),
                            ),
                          ),
                          child: const Text(
                            'Play Again',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      TextButton(
                        onPressed: _exit,
                        child: const Text(
                          'Back to Levels',
                          style: TextStyle(
                            color: Colors.white,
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

            Align(
              alignment:
                  Alignment.topCenter,
              child: ConfettiWidget(
                confettiController:
                    _confettiController,
                blastDirectionality:
                    BlastDirectionality
                        .explosive,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;

  final String value;

  const _StatCard({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius:
            BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment
                .spaceBetween,
        children: [
          Text(
            label,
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
                  FontWeight.w800,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}