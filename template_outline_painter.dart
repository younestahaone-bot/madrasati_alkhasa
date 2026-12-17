import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/coloring_template.dart';
import '../theme/app_theme.dart';

class TemplateOutlinePainter extends CustomPainter {
  final ColoringTemplateType templateType;

  const TemplateOutlinePainter({required this.templateType});

  @override
  void paint(Canvas canvas, Size size) {
    if (templateType == ColoringTemplateType.freeDraw) return;

    final outlinePaint = Paint()
      ..color = AppTheme.textDark.withValues(alpha: 0.72)
      ..strokeWidth = 4.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final double cx = size.width / 2;
    final double cy = size.height / 2;
    final double minDim = math.min(size.width, size.height);

    switch (templateType) {
      case ColoringTemplateType.freeDraw:
        break;
      case ColoringTemplateType.apple:
        final double r = minDim * 0.24;
        final appleRect = Rect.fromCenter(center: Offset(cx, cy + r * 0.12), width: r * 2.15, height: r * 1.95);
        canvas.drawOval(appleRect, outlinePaint);
        final stemPath = Path()
          ..moveTo(cx, appleRect.top + 4)
          ..quadraticBezierTo(cx + 4, appleRect.top - r * 0.35, cx + r * 0.18, appleRect.top - r * 0.42);
        canvas.drawPath(stemPath, outlinePaint);
        final leafRect = Rect.fromCenter(center: Offset(cx + r * 0.36, appleRect.top - r * 0.22), width: r * 0.55, height: r * 0.28);
        canvas.drawOval(leafRect, outlinePaint);
        break;
      case ColoringTemplateType.star:
        final double outerR = minDim * 0.32;
        final double innerR = outerR * 0.45;
        final path = Path();
        for (int i = 0; i < 10; i++) {
          final angle = -math.pi / 2 + (i * math.pi / 5);
          final radius = i.isEven ? outerR : innerR;
          final x = cx + radius * math.cos(angle);
          final y = cy + radius * math.sin(angle);
          if (i == 0) {
            path.moveTo(x, y);
          } else {
            path.lineTo(x, y);
          }
        }
        path.close();
        canvas.drawPath(path, outlinePaint);
        break;
      case ColoringTemplateType.mosque:
        final double baseW = minDim * 0.52;
        final double baseH = minDim * 0.28;
        final double topY = cy + baseH * 0.15;
        final baseRect = Rect.fromCenter(center: Offset(cx, topY + baseH / 2), width: baseW, height: baseH);
        canvas.drawRRect(RRect.fromRectAndRadius(baseRect, const Radius.circular(12)), outlinePaint);
        final doorRect = Rect.fromCenter(center: Offset(cx, baseRect.bottom - baseH * 0.28), width: baseW * 0.22, height: baseH * 0.52);
        canvas.drawRRect(RRect.fromRectAndRadius(doorRect, const Radius.circular(14)), outlinePaint);
        final domePath = Path()
          ..moveTo(cx - baseW * 0.34, topY)
          ..quadraticBezierTo(cx, topY - baseH * 0.95, cx + baseW * 0.34, topY)
          ..close();
        canvas.drawPath(domePath, outlinePaint);
        break;
      case ColoringTemplateType.heart:
        final double w = minDim * 0.30;
        final double h = minDim * 0.28;
        final path = Path()
          ..moveTo(cx, cy + h * 0.85)
          ..cubicTo(cx - w * 1.4, cy + h * 0.1, cx - w * 0.9, cy - h * 0.85, cx, cy - h * 0.25)
          ..cubicTo(cx + w * 0.9, cy - h * 0.85, cx + w * 1.4, cy + h * 0.1, cx, cy + h * 0.85)
          ..close();
        canvas.drawPath(path, outlinePaint);
        break;
    }
  }

  @override
  bool shouldRepaint(covariant TemplateOutlinePainter oldDelegate) {
    return oldDelegate.templateType != templateType;
  }
}
