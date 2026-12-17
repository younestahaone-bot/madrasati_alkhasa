import 'package:flutter/material.dart';
import '../models/coloring_template.dart';

const List<ColoringTemplate> coloringTemplates = [
  ColoringTemplate(type: ColoringTemplateType.freeDraw, title: 'رسم حر', emoji: '✏️', chipColor: Color(0xFFE0F2FE)),
  ColoringTemplate(type: ColoringTemplateType.apple, title: 'تفاحة', emoji: '🍎', chipColor: Color(0xFFFFE5EC)),
  ColoringTemplate(type: ColoringTemplateType.star, title: 'نجمة', emoji: '⭐', chipColor: Color(0xFFFEF3C7)),
  ColoringTemplate(type: ColoringTemplateType.mosque, title: 'مسجد', emoji: '🕌', chipColor: Color(0xFFDCFCE7)),
  ColoringTemplate(type: ColoringTemplateType.heart, title: 'قلب', emoji: '💖', chipColor: Color(0xFFF3E8FF)),
];
