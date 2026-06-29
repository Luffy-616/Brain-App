import 'package:flutter/material.dart';

class TriangleMathInstructionScreen extends StatelessWidget {
  final VoidCallback onStart;

  const TriangleMathInstructionScreen({
    super.key,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFF9800),
              Color(0xFFFF9800),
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
                Text(
                  'Triangle Math',
                  style: theme.textTheme.headlineMedium
                      ?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
                ),

                const SizedBox(height: 32),

                const _InstructionCard(
                  title: 'Task',
                  description:
                      'Solve the top number with the left-bottom number using the left operation.\n'
                      'Solve the top number with the right-bottom number using the right operation.\n'
                      'Add both results to get the final answer.',
                ),

                const SizedBox(height: 16),

                const _InstructionCard(
                  title: 'Levels',
                  description:
                      'Level 1: + +\n'
                      'Level 2: - +\n'
                      'Level 3: × -\n'
                      'Level 4: ÷ +\n'
                      'Level 5: Mixed operations with negatives.',
                ),

                const SizedBox(height: 16),

                const _InstructionCard(
                  title: 'Timing & Scoring',
                  description:
                      'You have 5–10 seconds per question.\n'
                      'Correct Answer = +1 point\n'
                      'Wrong / No Answer = 0\n'
                      'Focus on speed and accuracy!',
                ),

                const Spacer(),

                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: onStart,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor:
                          const Color(0xFFFF9800),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(24),
                      ),
                      elevation: 8,
                    ),
                    child: const Text(
                      'START',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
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

class _InstructionCard extends StatelessWidget {
  final String title;
  final String description;

  const _InstructionCard({
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black,
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFFF9800),
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              color: Colors.black87,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}