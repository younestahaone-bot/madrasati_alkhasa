import 'package:flutter/material.dart';

class SectionItem {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color cardColor;
  final Color badgeColor;
  final WidgetBuilder screenBuilder;

  const SectionItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.cardColor,
    required this.badgeColor,
    required this.screenBuilder,
  });
}
