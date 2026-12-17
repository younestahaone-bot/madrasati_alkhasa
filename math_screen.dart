import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class MathScreen extends StatefulWidget {
  const MathScreen({super.key});

  @override
  State<MathScreen> createState() => _MathScreenState();
}

class _MathScreenState extends State<MathScreen> {
  final Random _random = Random();
  final List<String> _emojis = const ['🍎', '⭐', '🎈', '🍓', '🦆', '🌸'];

  int _firstNum = 2;
  int _secondNum = 1;
  String _currentEmoji = '🍎';
  List<int> _options = const [2, 3, 4];
  int _stars = 0;
  String _feedback = 'عدّ الأشكال واختر الإجابة الصحيحة!';

  @override
  void initState() {
    super.initState();
    _generateQuestion();
  }

  void _generateQuestion() {
    final a = _random.nextInt(5) + 1;
    final b = _random.nextInt(4) + 1;
    final correct = a + b;
    final options = <int>{correct};
    while (options.length < 3) {
      final candidate = max(1, correct + _random.nextInt(5) - 2);
      options.add(candidate);
    }
    final shuffled = options.toList()..shuffle(_random);

    setState(() {
      _firstNum = a;
      _secondNum = b;
      _currentEmoji = _emojis[_random.nextInt(_emojis.length)];
      _options = shuffled;
      _feedback = 'كم عدد الأشكال معاً؟';
    });
  }

  void _checkAnswer(int choice) {
    final correct = _firstNum + _secondNum;
    if (choice == correct) {
      setState(() {
        _stars += 1;
        _feedback = 'أحسنت يا بطل! الإجابة $correct 🎉';
      });
      Future.delayed(const Duration(milliseconds: 900), () {
        if (mounted) _generateQuestion();
      });
    } else {
      setState(() {
        _feedback = 'حاول مرة أخرى! يمكنك العدّ بهدوء 😊';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFFFEF3C7),
          title: const Text('الحساب والعدّ الممتع', style: TextStyle(fontWeight: FontWeight.w800)),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  const Icon(Icons.star_rounded, color: AppTheme.starGold, size: 28),
                  const SizedBox(width: 4),
                  Text('$_stars', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                ],
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(_feedback, textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                const SizedBox(height: 16),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: const Color(0xFFD97706), width: 3),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 8,
                          runSpacing: 8,
                          children: List.generate(_firstNum, (_) => Text(_currentEmoji, style: const TextStyle(fontSize: 40))),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Text('+', style: TextStyle(fontSize: 44, fontWeight: FontWeight.w900, color: Color(0xFFD97706))),
                        ),
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 8,
                          runSpacing: 8,
                          children: List.generate(_secondNum, (_) => Text(_currentEmoji, style: const TextStyle(fontSize: 40))),
                        ),
                        const SizedBox(height: 24),
                        Text('$_firstNum  +  $_secondNum  =  ؟', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: AppTheme.textDark)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: _options.map((option) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: ElevatedButton(
                          onPressed: () => _checkAnswer(option),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFD97706),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                          ),
                          child: Text('$option', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900)),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
