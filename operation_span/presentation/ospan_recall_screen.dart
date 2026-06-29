import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../domain/operation_span_engine.dart';
import '../presentation/models/ospan_item.dart';

import 'ospan_end_screen.dart';

class OSpanRecallScreen extends StatefulWidget {
  final int level;
  final List<OSpanItem> items;

  const OSpanRecallScreen({
    super.key,
    required this.level,
    required this.items,
  });

  @override
  State<OSpanRecallScreen> createState() =>
      _OSpanRecallScreenState();
}

class _OSpanRecallScreenState
    extends State<OSpanRecallScreen> {
  late List<String> targetWords;
  late List<String> wordChoices;

  final List<String> selectedWords = [];

  Timer? _timer;
  int remainingSeconds = 10;

  @override
  void initState() {
    super.initState();

    targetWords =
        widget.items.map((e) => e.word).toList();

    wordChoices = [...targetWords];

    wordChoices.shuffle(Random());

    switch (widget.level) {
      case 1:
        remainingSeconds = 10;
        break;

      case 2:
        remainingSeconds = 15;
        break;

      default:
        remainingSeconds = 20;
    }

    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (!mounted) return;

        if (remainingSeconds <= 1) {
          timer.cancel();
          _submit();
          return;
        }

        setState(() {
          remainingSeconds--;
        });
      },
    );
  }

  void _selectWord(String word) {
    if (selectedWords.length >=
        targetWords.length) {
      return;
    }

    setState(() {
      selectedWords.add(word);
      wordChoices.remove(word);
    });

    if (selectedWords.length ==
        targetWords.length) {
      Future.delayed(
        const Duration(milliseconds: 300),
        _submit,
      );
    }
  }

  void _removeWord(int index) {
    final word = selectedWords[index];

    setState(() {
      selectedWords.removeAt(index);
      wordChoices.add(word);
    });
  }

  void _submit() {
    if (!mounted) return;

    _timer?.cancel();

    final score =
        OperationSpanEngine.scoreRecall(
      correctWords: targetWords,
      userWords: selectedWords,
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => OSpanEndScreen(
          level: widget.level,
          score: score,
          totalWords: targetWords.length,
          timeTaken:
              _getRecallTime() -
              remainingSeconds,
        ),
      ),
    );
  }

  int _getRecallTime() {
    switch (widget.level) {
      case 1:
        return 10;

      case 2:
        return 15;

      default:
        return 20;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress =
        remainingSeconds / _getRecallTime();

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
            padding:
                const EdgeInsets.all(20),
            child: Column(
              children: [
                LinearProgressIndicator(
                  value: progress,
                  backgroundColor:
                      Colors.white24,
                  valueColor:
                      const AlwaysStoppedAnimation(
                    Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  "Recall the words in order",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  "$remainingSeconds sec",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 30),

                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color:
                        Colors.white.withOpacity(
                      0.12,
                    ),
                    borderRadius:
                        BorderRadius.circular(
                      16,
                    ),
                  ),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(
                      selectedWords.length,
                      (index) {
                        return GestureDetector(
                          onTap: () =>
                              _removeWord(index),
                          child: Chip(
                            label: Text(
                              "${index + 1}. ${selectedWords[index]}",
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                Expanded(
                  child: SingleChildScrollView(
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children:
                          wordChoices.map(
                        (word) {
                          return ActionChip(
                            label: Text(word),
                            onPressed: () =>
                                _selectWord(
                              word,
                            ),
                          );
                        },
                      ).toList(),
                    ),
                  ),
                ),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _submit,
                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.white,
                      foregroundColor:
                          const Color(
                        0xFF512DA8,
                      ),
                    ),
                    child: const Text(
                      "SUBMIT",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}