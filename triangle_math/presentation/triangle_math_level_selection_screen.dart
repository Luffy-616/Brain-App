import 'package:flutter/material.dart';

import 'triangle_math_screen.dart';

class TriangleMathLevelSelectionScreen
    extends StatelessWidget {
  const TriangleMathLevelSelectionScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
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
                  operation: "+  +",
                  time: "10s",
                ),

                _levelCard(
                  context: context,
                  level: 2,
                  operation: "-  +",
                  time: "9s",
                ),

                _levelCard(
                  context: context,
                  level: 3,
                  operation: "×  -",
                  time: "8s",
                ),

                _levelCard(
                  context: context,
                  level: 4,
                  operation: "÷  +",
                  time: "7s",
                ),

                _levelCard(
                  context: context,
                  level: 5,
                  operation: "Mixed",
                  time: "5s",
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
    required String operation,
    required String time,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  TriangleMathScreen(level: level),
            ),
          );
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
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
                    "Ops: $operation",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    "Time: $time",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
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