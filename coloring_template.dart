import 'package:flutter/material.dart';

enum ColoringTemplateType {
  freeDraw,
  apple,
  star,
  mosque,
  heart,
}

class ColoringTemplate {
  final ColoringTemplateType type;
  final String title;
  final String emoji;
  final Color chipColor;

  const ColoringTemplate({
    required this.type,
    required this.title,
    required this.emoji,
    required this.chipColor,
  });
}
