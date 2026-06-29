import 'package:flutter/material.dart';

class OSpanIntroScreen extends StatelessWidget {
  final VoidCallback onStart;

  const OSpanIntroScreen({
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
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 32,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    'Operation Span Test',
                    style: theme
                        .textTheme.headlineMedium
                        ?.copyWith(
                      color: Colors.white,
                      fontWeight:
                          FontWeight.w900,
                    ),
                  ),

                  const SizedBox(height: 32),

                  const _InstructionCard(
                    title: 'Task',
                    description:
                        'You will see alternating math problems and words.\n\n'
                        'Solve the math silently and remember each word.',
                  ),

                  const SizedBox(height: 16),

                  const _InstructionCard(
                    title: 'How it Works',
                    description:
                        'Math Problem\n'
                        '↓\n'
                        'Word\n'
                        '↓\n'
                        'Math Problem\n'
                        '↓\n'
                        'Word\n'
                        '↓\n'
                        'Recall Screen\n\n'
                        'Recall the words in the exact order shown.',
                  ),

                  const SizedBox(height: 16),

                  const _InstructionCard(
                    title: 'Levels',
                    description:
                        'Level 1 → 2 Word Pairs\n'
                        'Level 2 → 3 Word Pairs\n'
                        'Level 3 → 4 Word Pairs',
                  ),

                  const SizedBox(height: 16),

                  const _InstructionCard(
                    title: 'Scoring',
                    description:
                        '1 Point = Correct word in correct position\n'
                        '0 Points = Wrong or skipped word\n\n'
                        'Only memory performance is scored.\n'
                        'Math accuracy is not recorded.',
                  ),

                  const SizedBox(height: 32),

                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: onStart,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.white,
                        foregroundColor:
                            const Color(
                          0xFF512DA8,
                        ),
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                            24,
                          ),
                        ),
                        elevation: 8,
                      ),
                      child: const Text(
                        'START',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight.w900,
                          letterSpacing: 1,
                        ),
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
        borderRadius:
            BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(
              0.15,
            ),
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
              color: Color(0xFF512DA8),
              fontWeight:
                  FontWeight.w800,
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