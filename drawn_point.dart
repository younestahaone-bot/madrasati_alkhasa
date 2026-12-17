import 'package:flutter/material.dart';

class DrawnPoint {
  final Offset offset;
  final Color color;
  final double strokeWidth;

  const DrawnPoint({
    required this.offset,
    required this.color,
    required this.strokeWidth,
  });
}
