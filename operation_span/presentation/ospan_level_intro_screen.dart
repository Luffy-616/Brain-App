import 'package:flutter/material.dart';

import 'ospan_screen.dart';

class OSpanLevelIntroScreen extends StatefulWidget {
  final int level;

  const OSpanLevelIntroScreen({
    super.key,
    required this.level,
  });

  @override
  State<OSpanLevelIntroScreen> createState() =>
      _OSpanLevelIntroScreenState();
}

class _OSpanLevelIntroScreenState
    extends State<OSpanLevelIntroScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(
      const Duration(seconds: 2),
      () {
        if (!mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => OSpanScreen(
              level: widget.level,
            ),
          ),
        );
      },
    );
  }

  String _getDescription() {
    switch (widget.level) {
      case 1:
        return "Remember 2 words while solving\nsimple math problems.";

      case 2:
        return "Remember 3 words in order.\nWorking memory demand increases.";

      case 3:
        return "Remember 4 words in order.\nMaximum memory challenge.";

      default:
        return "Prepare your memory.";
    }
  }

  String _getRecallTime() {
    switch (widget.level) {
      case 1:
        return "10 Seconds Recall";

      case 2:
        return "15 Seconds Recall";

      case 3:
        return "20 Seconds Recall";

      default:
        return "";
    }
  }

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
          child: Center(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 24,
              ),
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Text(
                    "LEVEL ${widget.level}",
                    style: const TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Get Ready",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 40),

                  Container(
                    padding:
                        const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white
                          .withOpacity(0.15),
                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),
                      border: Border.all(
                        color: Colors.white24,
                      ),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.memory,
                          color: Colors.white,
                          size: 60,
                        ),

                        const SizedBox(
                          height: 16,
                        ),

                        Text(
                          _getDescription(),
                          textAlign:
                              TextAlign.center,
                          style:
                              const TextStyle(
                            fontSize: 16,
                            color:
                                Colors.white,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(
                          height: 16,
                        ),

                        Text(
                          _getRecallTime(),
                          style:
                              const TextStyle(
                            color:
                                Colors.white70,
                            fontSize: 14,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 50),

                  const CircularProgressIndicator(
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}