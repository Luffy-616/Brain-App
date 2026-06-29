import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import '../domain/wcst_engine.dart';
import '../presentation/models/wcst_card.dart';
import '../presentation/models/wcst_trial.dart';

import 'wcst_end_screen.dart';
import 'package:provider/provider.dart';

import '../../../../shared/providers/xp_provider.dart';
import '../../../../shared/providers/progress_provider.dart';
class WCSTScreen extends StatefulWidget {
  final int level;

  const WCSTScreen({super.key, required this.level});

  @override
  State<WCSTScreen> createState() => _WCSTScreenState();
}

class _WCSTScreenState extends State<WCSTScreen> {
  late WCSTEngine engine;

  Timer? _uiTimer;

  late final AudioPlayer _audioPlayer;

  int currentIndex = 0;

  bool _answered = false;
  bool _processing = false;

  int? selectedIndex;

  bool _isNavigating = false;

  List<int> results = [];

  @override
  void initState() {
    super.initState();

    engine = WCSTEngine(level: widget.level);

    _audioPlayer = AudioPlayer()
      ..setPlayerMode(PlayerMode.lowLatency);

    _startTrial();

    _uiTimer = Timer.periodic(
      const Duration(milliseconds: 300),
      (_) {
        if (mounted) setState(() {});
      },
    );
  }

  // ---------------------------------------------------------
  // START TRIAL
  // ---------------------------------------------------------
  void _startTrial() {
    _answered = false;
    _processing = false;
    selectedIndex = null;

    engine.startTimer(
      engine.getTimeLimit(widget.level),
      _handleTimeUp,
    );

    setState(() {});
  }

  // ---------------------------------------------------------
  // TIME OUT
  // ---------------------------------------------------------
  void _handleTimeUp() {
    if (!mounted || _answered) return;

    setState(() {
      _answered = true;
    });

    _playSound(false);

    Future.delayed(
      const Duration(milliseconds: 700),
      _nextTrial,
    );
  }

  // ---------------------------------------------------------
  // SOUND
  // ---------------------------------------------------------
  Future<void> _playSound(bool correct) async {
    try {
      await _audioPlayer.stop();

      await _audioPlayer.play(
        AssetSource(
          correct
              ? 'sounds/correct.mp3'
              : 'sounds/wrong.mp3',
        ),
      );
    } catch (_) {}
  }

  // ---------------------------------------------------------
  // SELECT CARD
  // ---------------------------------------------------------
  void _selectCard(int index) {
    if (_processing || _answered) return;

    _processing = true;

    final selected = engine.currentTrial.choiceCards[index];
    final bool correct = engine.checkMatch(selected);

    setState(() {
      _answered = true;
      selectedIndex = index;
    });

    _playSound(correct);

    results.add(correct ? 1 : 0);

    Future.delayed(
      const Duration(milliseconds: 600),
      _nextTrial,
    );
  }

  // ---------------------------------------------------------
  // NEXT TRIAL (SAFE FLOW LIKE TRIANGLE SCREEN)
  // ---------------------------------------------------------
  void _nextTrial() {
    if (!mounted) return;

    currentIndex++;

    if (currentIndex >= 25) {
      _goToEndScreen();
      return;
    }

    engine.generateNextTrial();

    _startTrial();
  }

  // ---------------------------------------------------------
  // END SCREEN (SAFE NAVIGATION)
  // ---------------------------------------------------------
  void _goToEndScreen() {
    if (_isNavigating || !mounted) return;

    _isNavigating = true;

    engine.stopTimer();

    final score = results.where((e) => e == 1).length;

     // XP calculation
    final xp = score * 10;

     context.read<XPProvider>().addXP(
    amount: xp,
    gameId: "wcst",
  );

  // Update Progress
  context.read<ProgressProvider>().recordGameResult(
    xp: xp,
    brainCategory: "Logic",
  );


    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => WCSTEndScreen(
          score: score,
          totalTrials: currentIndex,
          totalErrors: currentIndex - score,
          perseverativeErrors: engine.perseverativeErrors,
          level: widget.level,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _uiTimer?.cancel();
    engine.stopTimer();
    _audioPlayer.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------
  // UI (purple theme like your triangle screen style)
  // ---------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    final trial = engine.currentTrial;

    final progress = (currentIndex / 25).clamp(0.0, 1.0);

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
              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.all(16),
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.white24,
                  valueColor: const AlwaysStoppedAnimation(Colors.white),
                ),
              ),

              const SizedBox(height: 10),

              _buildCard(trial.target),

              const SizedBox(height: 20),

              const Text(
                "Match the card",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Spacer(),

              GridView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.all(16),
                itemCount: 4,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (_, i) {
                  final card = trial.choiceCards[i];

                  return _buildCard(
                    card,
                    selected: selectedIndex == i,
                    onTap: () => _selectCard(i),
                  );
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // CARD UI (FIXED COLORS — always visible on purple bg)
  // ---------------------------------------------------------
  Widget _buildCard(
    WCSTCard card, {
    VoidCallback? onTap,
    bool selected = false,
  }) {
    final color = card.color;

    Widget shape;

    switch (card.shape) {
      case "circle":
        shape = Container(
          width: 40,
          height: 40,
          decoration:  BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        );
        break;

      case "square":
        shape = Container(width: 40, height: 40, color: color);
        break;

      case "triangle":
        shape = CustomPaint(
          size: const Size(40, 40),
          painter: _TrianglePainter(color),
        );
        break;

      case "diamond":
        shape = Transform.rotate(
          angle: 0.785398,
          child: Container(width: 40, height: 40, color: color),
        );
        break;

      default:
        shape = const SizedBox();
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(
            color: selected ? Colors.white : Colors.white38,
            width: selected ? 3 : 1.5,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            shape,
            const SizedBox(height: 10),
            Text(
              "${card.count}",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}

// -------------------------------------------------------------
// TRIANGLE PAINTER
// -------------------------------------------------------------
class _TrianglePainter extends CustomPainter {
  final Color color;

  _TrianglePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}