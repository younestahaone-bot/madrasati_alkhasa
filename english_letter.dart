import 'package:flutter/material.dart';

class EnglishLetter {
  final String letter;
  final String word;
  final String meaningAr;
  final String emoji;
  final Color accentColor;
  final String soundAsset;
  final String songAsset;

  const EnglishLetter({
    required this.letter,
    required this.word,
    required this.meaningAr,
    required this.emoji,
    required this.accentColor,
    required this.soundAsset,
    required this.songAsset,
  });
}
