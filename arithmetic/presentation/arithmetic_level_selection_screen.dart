import 'package:flutter/material.dart';

import 'arithmetic_level_intro_screen.dart';

class ArithmeticLevelSelectionScreen extends StatelessWidget {
  const ArithmeticLevelSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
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
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 32,
            ),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  "Select Level",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 32),

                _levelCard(
                  context: context,
                  level: 1,
                  title: "Addition",
                  difficulty: "Easy",
                  time: "90 Seconds",
                ),

                _levelCard(
                  context: context,
                  level: 2,
                  title: "Subtraction",
                  difficulty: "Moderate",
                  time: "75 Seconds",
                ),

                _levelCard(
                  context: context,
                  level: 3,
                  title: "Multiplication",
                  difficulty: "Moderate-Hard",
                  time: "60 Seconds",
                ),

                _levelCard(
                  context: context,
                  level: 4,
                  title: "Mixed Operations",
                  difficulty: "Hard",
                  time: "45 Seconds",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _levelCard({
    required BuildContext context,
    required int level,
    required String title,
    required String difficulty,
    required String time,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 16,
      ),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  ArithmeticLevelIntroScreen(
                level: level,
              ),
            ),
          );
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(
              0.15,
            ),
            borderRadius:
                BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,
            children: [
              Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    "Level $level",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontWeight:
                          FontWeight.w600,
                    ),
                  ),
                ],
              ),

              Column(
                crossAxisAlignment:
                    CrossAxisAlignment.end,
                children: [
                  Text(
                    "Difficulty: $difficulty",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight:
                          FontWeight.w600,
                    ),
                  ),
                  Text(
                    "Time: $time",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight:
                          FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}