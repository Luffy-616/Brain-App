import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';

import '../../../../shared/providers/game_audio_service.dart';

import 'wcst_screen.dart';

class WCSTEndScreen extends StatefulWidget {
  final int score;
  final int totalTrials;
  final int totalErrors;
  final int perseverativeErrors;
  final int level;

  const WCSTEndScreen({
    super.key,
    required this.score,
    required this.totalTrials,
    required this.totalErrors,
    required this.perseverativeErrors,
    required this.level,
  });

  @override
  State<WCSTEndScreen> createState() => _WCSTEndScreenState();
}

class _WCSTEndScreenState extends State<WCSTEndScreen>
    with SingleTickerProviderStateMixin {
  late ConfettiController _confettiController;
  late AnimationController _xpController;
  late Animation<int> _xpAnimation;
  late final GameAudioService _audioService;

  int get xpEarned => widget.score * 3;

  double get accuracy =>
      widget.totalTrials == 0
          ? 0
          : (widget.score / widget.totalTrials);

  @override
  void initState() {
    super.initState();

    // CONFETTI
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 4),
    );
    _confettiController.play();

    // SOUND
    _audioService = GameAudioService();
    _audioService.play();

    // XP ANIMATION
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
    if (accuracy >= 0.85) return 3;
    if (accuracy >= 0.6) return 2;
    return 1;
  }

  void _restart() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => WCSTScreen(level: widget.level),
      ),
    );
  }

  void _exit() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final stars = _calculateStars();
    final accuracyText = (accuracy * 100).toStringAsFixed(0);

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        body: Stack(
          children: [
            // BACKGROUND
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

            // SCROLLABLE CONTENT — Positioned.fill gives it a definite
            // height inside the Stack so SingleChildScrollView can scroll
            Positioned.fill(
              child: SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        const SizedBox(height: 30),

                        const Text(
                          "Excellent Performance!",
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Level ${widget.level} Complete",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 25),

                        // STARS
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            3,
                            (i) => Icon(
                              i < stars ? Icons.star : Icons.star_border,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        // XP
                        AnimatedBuilder(
                          animation: _xpAnimation,
                          builder: (_, __) {
                            return Text(
                              "+${_xpAnimation.value} XP",
                              style: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 30),

                        _StatCard(
                          title: "Correct Responses",
                          value: "${widget.score}",
                        ),

                        _StatCard(
                          title: "Total Trials",
                          value: "${widget.totalTrials}",
                        ),

                        _StatCard(
                          title: "Errors",
                          value: "${widget.totalErrors}",
                        ),

                        _StatCard(
                          title: "Perseverative Errors",
                          value: "${widget.perseverativeErrors}",
                        ),

                        _StatCard(
                          title: "Accuracy",
                          value: "$accuracyText%",
                        ),

                        const SizedBox(height: 30),

                        // PLAY AGAIN
                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            onPressed: _restart,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: const Color(0xFF512DA8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: const Text(
                              "Play Again",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        TextButton(
                          onPressed: _exit,
                          child: const Text(
                            "Back",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // CONFETTI
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                emissionFrequency: 0.05,
                numberOfParticles: 20,
                gravity: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// STAT CARD
// -----------------------------------------------------------------------------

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
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}