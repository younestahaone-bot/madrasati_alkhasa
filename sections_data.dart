import 'package:flutter/material.dart';
import '../models/section_item.dart';
import '../screens/arabic_screen.dart';
import '../screens/english_screen.dart';
import '../screens/math_screen.dart';
import '../screens/quran_screen.dart';
import '../screens/religion_screen.dart';
import '../screens/coloring_screen.dart';

final List<SectionItem> appSections = [
  SectionItem(
    id: 'arabic',
    title: 'العربي',
    subtitle: 'حروف وأناشيد',
    icon: Icons.abc_rounded,
    cardColor: const Color(0xFFFFE5EC),
    badgeColor: const Color(0xFFE05780),
    screenBuilder: (_) => const ArabicScreen(),
  ),
  SectionItem(
    id: 'english',
    title: 'الإنجليزي',
    subtitle: 'ABC & Words',
    icon: Icons.translate_rounded,
    cardColor: const Color(0xFFE0F2FE),
    badgeColor: const Color(0xFF0284C7),
    screenBuilder: (_) => const EnglishScreen(),
  ),
  SectionItem(
    id: 'math',
    title: 'الحساب',
    subtitle: 'أرقام وعدّ',
    icon: Icons.calculate_rounded,
    cardColor: const Color(0xFFFEF3C7),
    badgeColor: const Color(0xFFD97706),
    screenBuilder: (_) => const MathScreen(),
  ),
  SectionItem(
    id: 'quran',
    title: 'القرآن الكريم',
    subtitle: 'حفظ وتكرار',
    icon: Icons.menu_book_rounded,
    cardColor: const Color(0xFFDCFCE7),
    badgeColor: const Color(0xFF16A34A),
    screenBuilder: (_) => const QuranScreen(),
  ),
  SectionItem(
    id: 'religion',
    title: 'الدين',
    subtitle: 'وضوء وصلاة وحج',
    icon: Icons.mosque_rounded,
    cardColor: const Color(0xFFF3E8FF),
    badgeColor: const Color(0xFF7E22CE),
    screenBuilder: (_) => const ReligionScreen(),
  ),
  SectionItem(
    id: 'coloring',
    title: 'التلوين',
    subtitle: 'رسم وألوان',
    icon: Icons.palette_rounded,
    cardColor: const Color(0xFFFFEDD5),
    badgeColor: const Color(0xFFEA580C),
    screenBuilder: (_) => const ColoringScreen(),
  ),
];
