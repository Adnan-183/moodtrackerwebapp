import 'package:flutter/material.dart';
import '../utils/enums.dart';

class MoodPainter extends CustomPainter {
  final MoodType mood;
  final Color color;

  MoodPainter({
    required this.mood,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final facePaint = Paint()
      ..color = color.withOpacity(0.18)
      ..style = PaintingStyle.fill;

    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;

    canvas.drawCircle(
      Offset(w / 2, h / 2),
      w * 0.45,
      facePaint,
    );

    canvas.drawCircle(
      Offset(w * 0.35, h * 0.38),
      w * 0.055,
      fillPaint,
    );

    canvas.drawCircle(
      Offset(w * 0.65, h * 0.38),
      w * 0.055,
      fillPaint,
    );

    if (mood == MoodType.happy) {
      final leftBrow = Path()
        ..moveTo(w * 0.25, h * 0.26)
        ..lineTo(w * 0.42, h * 0.20);

      final rightBrow = Path()
        ..moveTo(w * 0.58, h * 0.20)
        ..lineTo(w * 0.75, h * 0.26);

      canvas.drawPath(leftBrow, linePaint);
      canvas.drawPath(rightBrow, linePaint);

      canvas.drawArc(
        Rect.fromLTWH(
          w * 0.28,
          h * 0.42,
          w * 0.44,
          h * 0.32,
        ),
        0,
        3.14,
        false,
        linePaint,
      );
    }

    if (mood == MoodType.neutral) {
      final mouth = Path()
        ..moveTo(w * 0.32, h * 0.65)
        ..lineTo(w * 0.68, h * 0.65);


      canvas.drawPath(mouth, linePaint);
    }

    if (mood == MoodType.sad) {
      final leftBrow = Path()
        ..moveTo(w * 0.25, h * 0.28)
        ..lineTo(w * 0.43, h * 0.20);

      final rightBrow = Path()
        ..moveTo(w * 0.57, h * 0.20)
        ..lineTo(w * 0.75, h * 0.28);

      canvas.drawPath(leftBrow, linePaint);
      canvas.drawPath(rightBrow, linePaint);

      canvas.drawArc(
        Rect.fromLTWH(
          w * 0.28,
          h * 0.55,
          w * 0.44,
          h * 0.28,
        ),
        3.10,
        3.10,
        false,
        linePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant MoodPainter oldDelegate) {
    return oldDelegate.mood != mood || oldDelegate.color != color;
  }
}