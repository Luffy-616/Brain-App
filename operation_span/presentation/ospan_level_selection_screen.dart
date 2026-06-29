import 'package:flutter/material.dart';

import 'ospan_level_intro_screen.dart';

class OSpanLevelSelectionScreen extends StatelessWidget {
  const OSpanLevelSelectionScreen({super.key});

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
                  pairs: "2 Pairs",
                  recallTime: "10 sec",
                ),

                _levelCard(
                  context: context,
                  level: 2,
                  pairs: "3 Pairs",
                  recallTime: "15 sec",
                ),

                _levelCard(
                  context: context,
                  level: 3,
                  pairs: "4 Pairs",
                  recallTime: "20 sec",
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
    required String pairs,
    required String recallTime,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => OSpanLevelIntroScreen(
                level: level,
              ),
            ),
          );
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius:
                BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Level $level",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),

              Column(
                crossAxisAlignment:
                    CrossAxisAlignment.end,
                children: [
                  Text(
                    "Memory: $pairs",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight:
                          FontWeight.w600,
                    ),
                  ),
                  Text(
                    "Recall: $recallTime",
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