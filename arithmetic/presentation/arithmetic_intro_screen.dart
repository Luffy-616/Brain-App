import 'package:flutter/material.dart';

class ArithmeticInstructionScreen extends StatelessWidget {
  final VoidCallback onStart;

  const ArithmeticInstructionScreen({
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
                    'Arithmetic Test',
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
                        'Solve arithmetic questions as quickly and accurately as possible.\n\n'
                        'Each question has 3 answer options.\n'
                        'Select the correct answer before moving to the next question.',
                  ),

                  const SizedBox(height: 16),

                  const _InstructionCard(
                    title: 'How it Works',
                    description:
                        '• 25 questions per level\n'
                        '• One question shown at a time\n'
                        '• Next question appears automatically after selection\n'
                        '• No feedback is shown during the test\n'
                        '• The timer starts when the test begins',
                  ),

                  const SizedBox(height: 16),

                  const _InstructionCard(
                    title: 'Levels',
                    description:
                        'Level 1 – Addition (90 sec)\n'
                        'Level 2 – Subtraction (75 sec)\n'
                        'Level 3 – Multiplication (60 sec)\n'
                        'Level 4 – Mixed Operations (45 sec)',
                  ),

                  const SizedBox(height: 16),

                  const _InstructionCard(
                    title: 'Scoring',
                    description:
                        'Correct Answer = +1\n'
                        'Wrong Answer = 0\n'
                        'Skipped Answer = 0\n\n'
                        'No negative marking.\n'
                        'Accuracy and completion time are recorded.',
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
                              BorderRadius
                                  .circular(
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