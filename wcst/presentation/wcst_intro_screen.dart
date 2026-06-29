import 'package:flutter/material.dart';

class WCSTInstructionScreen extends StatelessWidget {
  final VoidCallback onStart;

  const WCSTInstructionScreen({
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

            /// 🔥 FIX — make content scrollable
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Title
                  Text(
                    'Card Sorting Test',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),

                  const SizedBox(height: 32),

                  /// Instruction Cards
                  const _InstructionCard(
                    title: 'Task',
                    description:
                        'Match the top target card with one of the four cards below.\n'
                        'The matching rule is hidden.\n'
                        'It could be based on Color, Shape, or Number.',
                  ),

                  const SizedBox(height: 16),

                  const _InstructionCard(
                    title: 'How it Works',
                    description:
                        'After each response, you get immediate feedback:\n'
                        '• Correct\n'
                        '• Incorrect\n\n'
                        'The sorting rule will suddenly change during the task.\n'
                        'Try to detect the new rule and adjust quickly.',
                  ),

                  const SizedBox(height: 16),

                  const _InstructionCard(
                    title: 'Scoring',
                    description:
                        'Work as accurately as possible.\n'
                        'Responses are timed and errors are tracked.\n'
                        'Perseverative errors (sticking to an old rule) are recorded.',
                  ),

                  const SizedBox(height: 32),

                  /// Start Button
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: onStart,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF512DA8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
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

                  const SizedBox(height: 20), // extra spacing for safety
                ],
              ),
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
            color: Colors.black.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF512DA8),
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