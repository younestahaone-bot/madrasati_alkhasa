import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MadrasatiApp());
}

class MadrasatiApp extends StatelessWidget {
  const MadrasatiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مدرستي الخاصة',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00B4D8)),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = [
      (
        'الحروف العربية',
        Icons.abc,
        const Color(0xFFFF7B54),
        const ArabicLettersScreen(),
      ),
      (
        'English Letters',
        Icons.translate,
        const Color(0xFF4CC9F0),
        const EnglishLettersScreen(),
      ),
      (
        'الألعاب الممتعة',
        Icons.sports_esports,
        const Color(0xFF7209B7),
        const GamesScreen(),
      ),
      (
        'نصائح جميلة',
        Icons.lightbulb,
        const Color(0xFFFFB703),
        const TipsScreen(),
      ),
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFF8E7),
              Color(0xFFE0F7FA),
              Color(0xFFF3E5F5),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.school, color: Color(0xFF0096C7), size: 32),
                      SizedBox(width: 10),
                      Text(
                        'مدرستي الخاصة',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF023047),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'أهلاً يا بطل! اختر مغامرتك اليوم 🌟',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF334155),
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: GridView.builder(
                    itemCount: sections.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 0.95,
                    ),
                    itemBuilder: (context, index) {
                      final (title, icon, color, page) = sections[index];
                      return InkWell(
                        borderRadius: BorderRadius.circular(24),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => Directionality(
                                textDirection: TextDirection.rtl,
                                child: page,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: color.withValues(alpha: 0.35),
                                blurRadius: 10,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.25),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(icon, size: 42, color: Colors.white),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                title,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ArabicLettersScreen extends StatelessWidget {
  const ArabicLettersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const letters = [
      'أ', 'ب', 'ت', 'ث', 'ج', 'ح', 'خ', 'د', 'ذ', 'ر',
      'ز', 'س', 'ش', 'ص', 'ض', 'ط', 'ظ', 'ع', 'غ', 'ف',
      'ق', 'ك', 'ل', 'م', 'ن', 'هـ', 'و', 'ي',
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('الحروف العربية')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: letters.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return Card(
            color: const Color(0xFFFFF3E0),
            child: Center(
              child: Text(
                letters[index],
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFE65100),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class EnglishLettersScreen extends StatelessWidget {
  const EnglishLettersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final letters = List.generate(26, (i) => String.fromCharCode(65 + i));
    return Scaffold(
      appBar: AppBar(title: const Text('English Letters')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: letters.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return Card(
            color: const Color(0xFFE1F5FE),
            child: Center(
              child: Text(
                letters[index],
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0277BD),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final String answer;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.answer,
  });
}

class GamesScreen extends StatefulWidget {
  const GamesScreen({super.key});

  @override
  State<GamesScreen> createState() => _GamesScreenState();
}

class _GamesScreenState extends State<GamesScreen> {
  static const List<QuizQuestion> _questions = [
    QuizQuestion(
      question: 'كم عدد التفاحات؟ 🍎 🍎 🍎',
      options: ['2', '3', '4'],
      answer: '3',
    ),
    QuizQuestion(
      question: 'ما لون الموز؟ 🍌',
      options: ['أصفر', 'أزرق', 'أحمر'],
      answer: 'أصفر',
    ),
    QuizQuestion(
      question: 'كم عدد النجوم؟ ⭐ ⭐',
      options: ['1', '2', '5'],
      answer: '2',
    ),
    QuizQuestion(
      question: 'أين الحيوان الذي يقول مياو؟',
      options: ['🐱', '🐶', '🐮'],
      answer: '🐱',
    ),
  ];

  int _currentIndex = 0;
  int _score = 0;
  String _feedback = '';

  void _checkAnswer(String selected) {
    final correct = _questions[_currentIndex].answer;
    setState(() {
      if (selected == correct) {
        _score++;
        _feedback = 'برافو عليك! إجابة صحيحة 🎉';
      } else {
        _feedback = 'حاول مرة أخرى يا بطل 😊';
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % _questions.length;
      _feedback = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_currentIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('الألعاب الممتعة')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'نقاطك: $_score ⭐',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Card(
              color: const Color(0xFFF3E5F5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  q.question,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            ...q.options.map(
              (opt) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () => _checkAnswer(opt),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7209B7),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(opt, style: const TextStyle(fontSize: 22)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _feedback,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: _nextQuestion,
              icon: const Icon(Icons.arrow_forward),
              label: const Text('السؤال التالي'),
            ),
          ],
        ),
      ),
    );
  }
}

class TipsScreen extends StatelessWidget {
  const TipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const tips = [
      ('اغسل يديك', 'اغسل يديك بالماء والصابون قبل الأكل وبعده 🧼'),
      ('نظف أسنانك', 'فرّش أسنانك في الصباح وقبل النوم 🪥'),
      ('اشرب الماء', 'شرب الماء يجعلك نشيطاً وصحياً 💧'),
      ('احترم الكبار', 'تحدث بلطف وأدب مع والديك ومعلميك ❤️'),
      ('رتب ألعابك', 'بعد اللعب، أعد ألعابك إلى مكانها 🧸'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('نصائح جميلة')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tips.length,
        itemBuilder: (context, index) {
          final (title, body) = tips[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            color: const Color(0xFFFFF8E1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: const Icon(
                Icons.star,
                color: Color(0xFFFFB703),
                size: 32,
              ),
              title: Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(body, style: const TextStyle(fontSize: 15)),
            ),
          );
        },
      ),
    );
  }
}

