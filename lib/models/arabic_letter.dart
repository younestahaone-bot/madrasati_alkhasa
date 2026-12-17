import 'package:flutter/material.dart';

class ArabicLetter {
  final String id;
  final String letter;
  final String exampleWord;
  final String emoji;
  final Color accentColor;
  final String letterSoundAsset;
  final String songAsset;
  final String songPreviewText;

  const ArabicLetter({
    required this.id,
    required this.letter,
    required this.exampleWord,
    required this.emoji,
    required this.accentColor,
    required this.letterSoundAsset,
    required this.songAsset,
    required this.songPreviewText,
  });
}
