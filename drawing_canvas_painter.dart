import 'package:flutter/material.dart';
import '../models/drawn_point.dart';

class DrawingCanvasPainter extends CustomPainter {
  final List<DrawnPoint?> points;

  const DrawingCanvasPainter({required this.points});

  @override
  void paint(Canvas canvas, Size size) {
    for (int i = 0; i < points.length - 1; i++) {
      final current = points[i];
      final next = points[i + 1];

      if (current != null && next != null) {
        final paint = Paint()
          ..color = current.color
          ..strokeWidth = current.strokeWidth
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke;

        canvas.drawLine(current.offset, next.offset, paint);
      } else if (current != null && next == null) {
        final dotPaint = Paint()
          ..color = current.color
          ..style = PaintingStyle.fill;

        canvas.drawCircle(current.offset, current.strokeWidth / 2, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant DrawingCanvasPainter oldDelegate) {
    return true;
  }
}
