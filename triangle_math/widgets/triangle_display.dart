// triangle_display.dart

import 'package:flutter/material.dart';

import '../presentation/models/triangle_math_question.dart';

class TriangleDisplay extends StatelessWidget {
  final TriangleMathQuestion question;

  const TriangleDisplay({
    super.key,
    required this.question,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      height: 240,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(260, 240),
            painter: _TrianglePainter(),
          ),

          Positioned(
            top: 10,
            child: _numberCircle(
              question.topNumber,
            ),
          ),

          Positioned(
            left: 15,
            bottom: 20,
            child: _numberCircle(
              question.leftBottomNumber,
            ),
          ),

          Positioned(
            right: 15,
            bottom: 20,
            child: _numberCircle(
              question.rightBottomNumber,
            ),
          ),

          Positioned(
            left: 65,
            top: 90,
            child: _operationCircle(
              question.leftOperation,
            ),
          ),

          Positioned(
            right: 65,
            top: 90,
            child: _operationCircle(
              question.rightOperation,
            ),
          ),
        ],
      ),
    );
  }

  Widget _numberCircle(int number) {
    return Container(
      width: 70,
      height: 70,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        number.toString(),
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w900,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _operationCircle(String operation) {
    return Container(
      width: 50,
      height: 50,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.orange,
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white,
          width: 3,
        ),
      ),
      child: Text(
        operation,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w900,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke;

    final path = Path();

    path.moveTo(size.width / 2, 45);

    path.lineTo(45, size.height - 45);

    path.lineTo(
      size.width - 45,
      size.height - 45,
    );

    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}