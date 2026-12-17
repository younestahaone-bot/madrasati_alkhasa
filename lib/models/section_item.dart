import 'package:flutter/material.dart';

class SectionItem {
  final String id;
  final String titleAr;
  final String subtitleAr;
  final IconData icon;
  final Color cardColor;
  final Color accentColor;

  const SectionItem({
    required this.id,
    required this.titleAr,
    required this.subtitleAr,
    required this.icon,
    required this.cardColor,
    required this.accentColor,
  });
}
