import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../shared/providers/xp_provider.dart';
import '../../../../shared/providers/progress_provider.dart';

import '../domain/operation_span_engine.dart';
import '../presentation/models/ospan_item.dart';

import '../widgets/ospan_math_card.dart';
import '../widgets/ospan_progress_bar.dart';
import '../widgets/ospan_word_card.dart';

import 'ospan_recall_screen.dart';

class OSpanScreen extends StatefulWidget {
  final int level;

  const OSpanScreen({
    super.key,
    required this.level,
  });

  @override
  State<OSpanScreen> createState() => _OSpanScreenState();
}

class _OSpanScreenState extends State<OSpanScreen> {
  late List<OSpanItem> items;

  int currentIndex = 0;

  bool showingMath = true;

  Timer? _timer;

  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();

    items = OperationSpanEngine.generateItems(
      widget.level,
    );

    _startSequence();
  }

  void _startSequence() {
    _timer?.cancel();

    if (showingMath) {
      _timer = Timer(
        const Duration(seconds: 4),
        _showWord,
      );
    } else {
      _timer = Timer(
        const Duration(seconds: 2),
        _nextItem,
      );
    }
  }

  void _showWord() {
    if (!mounted || _isNavigating) return;

    setState(() {
      showingMath = false;
    });

    _startSequence();
  }

  void _nextItem() {
    if (!mounted || _isNavigating) return;

    if (currentIndex >= items.length - 1) {
      _goToRecall();
      return;
    }

    setState(() {
      currentIndex++;
      showingMath = true;
    });

    _startSequence();
  }

  void _goToRecall() {
    if (_isNavigating || !mounted) return;

    _isNavigating = true;

    _timer?.cancel();

    final xp = items.length * 5;

    // SAFE XP + PROGRESS UPDATE
    try {
      context.read<XPProvider>().addXP(
        amount: xp,
        gameId: "operation_span",
      );

      context.read<ProgressProvider>().recordGameResult(
        xp: xp,
        brainCategory: "Memory",
      );
    } catch (e) {
      debugPrint("Progress update failed: $e");
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => OSpanRecallScreen(
          level: widget.level,
          items: items,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = items[currentIndex];

    final progress =
        (currentIndex + 1) / items.length;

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
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 12),

                OSpanProgressBar(
                  progress: progress,
                ),

                const SizedBox(height: 40),

                Text(
                  showingMath
                      ? "Solve Silently"
                      : "Remember This Word",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: showingMath
                      ? OSpanMathCard(
                          key: ValueKey(item.mathProblem),
                          problem: item.mathProblem,
                        )
                      : OSpanWordCard(
                          key: ValueKey(item.word),
                          word: item.word,
                        ),
                ),

                const Spacer(),

                Text(
                  "${currentIndex + 1}/${items.length}",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}