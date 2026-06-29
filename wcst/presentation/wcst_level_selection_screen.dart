import 'package:flutter/material.dart';
import 'wcst_level_intro_screen.dart';

class WCSTLevelSelectionScreen extends StatelessWidget {
  const WCSTLevelSelectionScreen({super.key});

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
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                  rule: "Color Rule",
                  time: "Unlimited",
                ),

                _levelCard(
                  context: context,
                  level: 2,
                  rule: "Shape Rule",
                  time: "Unlimited",
                ),

                _levelCard(
                  context: context,
                  level: 3,
                  rule: "Count Rule",
                  time: "Unlimited",
                ),

                _levelCard(
                  context: context,
                  level: 4,
                  rule: "Shifting Rules",
                  time: "Unlimited",
                ),

                _levelCard(
                  context: context,
                  level: 5,
                  rule: "Full WCST",
                  time: "Standard",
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
    required String rule,
    required String time,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => WCSTLevelIntroScreen(level: level),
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "Rule: $rule",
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