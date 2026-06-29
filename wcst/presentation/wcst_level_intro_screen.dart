import 'package:flutter/material.dart';

import 'wcst_screen.dart';

class WCSTLevelIntroScreen extends StatefulWidget {
  final int level;

  const WCSTLevelIntroScreen({
    super.key,
    required this.level,
  });

  @override
  State<WCSTLevelIntroScreen> createState() =>
      _WCSTLevelIntroScreenState();
}

class _WCSTLevelIntroScreenState
    extends State<WCSTLevelIntroScreen> {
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
            builder: (_) => WCSTScreen(
              level: widget.level,
            ),
          ),
        );
      },
    );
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
                      const EdgeInsets.all(20),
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
                        Icons.psychology,
                        color: Colors.white,
                        size: 60,
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      Text(
                        _getLevelDescription(),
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
    );
  }

  String _getLevelDescription() {
    switch (widget.level) {
      case 1:
        return
            "Focus on identifying\nsimple matching patterns.";

      case 2:
        return
            "Rules may shift more frequently.\nStay alert.";

      case 3:
        return
            "Distractors become stronger.\nAdapt quickly.";

      case 4:
        return
            "Hidden rules will become\nharder to detect.";

      case 5:
        return
            "Maximum difficulty.\nUse flexibility and speed.";

      default:
        return
            "Prepare for the challenge.";
    }
  }
}