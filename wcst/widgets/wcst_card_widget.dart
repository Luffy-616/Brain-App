import 'package:flutter/material.dart';
import '../domain/wcst_engine.dart';
import '../presentation/models/wcst_card.dart';

class WCSTCardWidget extends StatelessWidget {
  final WCSTCard card;
  final bool isTarget;
  final bool isSelected;
  final bool showResult;
  final bool isCorrect;
  final VoidCallback? onTap;

  const WCSTCardWidget({
    super.key,
    required this.card,
    this.isTarget = false,
    this.isSelected = false,
    this.showResult = false,
    this.isCorrect = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color borderColor = Colors.white24;

    if (showResult && isSelected) {
      borderColor = isCorrect ? Colors.green : Colors.red;
    } else if (isSelected) {
      borderColor = Colors.yellow;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: isTarget ? 120 : 80,
        height: isTarget ? 120 : 80,
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: Center(child: _buildCardVisual()),
      ),
    );
  }

  Widget _buildCardVisual() {
    double shapeSize = isTarget ? 48 : 32;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _ShapeRenderer(
          shape: card.shape,
          color: Colors.white,
          size: shapeSize,
        ),
        const SizedBox(height: 6),
        Text(
          "${card.count}",
          style: TextStyle(
            color: Colors.white,
            fontSize: isTarget ? 20 : 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

/// ------------------------------------------------------------
///  SHAPE RENDERER (CustomPainter)
/// ------------------------------------------------------------
class _ShapeRenderer extends StatelessWidget {
  final String shape;
  final Color color;
  final double size;

  const _ShapeRenderer({
    required this.shape,
    required this.color,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _ShapePainter(shape: shape, color: color),
    );
  }
}

class _ShapePainter extends CustomPainter {
  final String shape;
  final Color color;

  _ShapePainter({required this.shape, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;

    switch (shape) {
      case 'circle':
        canvas.drawCircle(Offset(w / 2, h / 2), w / 2, paint);
        break;

      case 'square':
        canvas.drawRect(Rect.fromLTWH(0, 0, w, h), paint);
        break;

      case 'triangle':
        final path = Path()
          ..moveTo(w / 2, 0)
          ..lineTo(w, h)
          ..lineTo(0, h)
          ..close();
        canvas.drawPath(path, paint);
        break;

      case 'diamond':
        final path = Path()
          ..moveTo(w / 2, 0)      // Top
          ..lineTo(w, h / 2)      // Right
          ..lineTo(w / 2, h)      // Bottom
          ..lineTo(0, h / 2)      // Left
          ..close();
        canvas.drawPath(path, paint);
        break;

      default:
        // fallback
        canvas.drawCircle(Offset(w / 2, h / 2), w / 4, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}