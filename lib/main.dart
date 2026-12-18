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

class SectionItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Widget page;

  const SectionItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.page,
  });
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = [
      const SectionItem(
        title: 'الحروف العربية',
        subtitle: 'أ ب ت مع كلمات',
        icon: Icons.abc,
        color: Color(0xFFFF7B54),
        page: ArabicLettersScreen(),
      ),
      const SectionItem(
        title: 'English Letters',
        subtitle: 'A B C in order',
        icon: Icons.translate,
        color: Color(0xFF4CC9F0),
        page: EnglishLettersScreen(),
      ),
      const SectionItem(
        title: 'الأرقام',
        subtitle: 'عدّ من 1 إلى 10',
        icon: Icons.looks_one,
        color: Color(0xFF2A9D8F),
        page: NumbersScreen(),
      ),
      const SectionItem(
        title: 'الألوان والأشكال',
        subtitle: 'تعرف على الألوان',
        icon: Icons.palette,
        color: Color(0xFFE76F51),
        page: ColorsAndShapesScreen(),
      ),
      const SectionItem(
        title: 'الألعاب الممتعة',
        subtitle: 'اختبارات ونقاط',
        icon: Icons.sports_esports,
        color: Color(0xFF7209B7),
        page: GamesScreen(),
      ),
      const SectionItem(
        title: 'أذكار الصباح والمساء',
        subtitle: 'أذكار يومية للطفل',
        icon: Icons.wb_sunny,
        color: Color(0xFFF4A261),
        page: AzkarScreen(),
      ),
      const SectionItem(
        title: 'تعليم الوضوء',
        subtitle: 'خطوات الوضوء',
        icon: Icons.water_drop,
        color: Color(0xFF0096C7),
        page: GuideScreen(
          title: 'تعليم الوضوء',
          accentColor: Color(0xFF0096C7),
          steps: [
            ('1. النية', 'أنوي الوضوء في قلبي للصلاة 🤍'),
            ('2. التسمية', 'أقول: بسم الله الرحمن الرحيم ✨'),
            ('3. غسل الكفين', 'أغسل كفي ثلاث مرات بالماء 🖐️'),
            ('4. المضمضة والاستنشاق', 'أتمضمض وأستنشق ثلاث مرات 💧'),
            ('5. غسل الوجه', 'أغسل وجهي كاملاً ثلاث مرات 😊'),
            ('6. غسل اليدين', 'أغسل يدي إلى المرفقين ثلاث مرات 👐'),
            ('7. مسح الرأس والأذنين', 'أمسح رأسي وأذني مرة واحدة 🧢'),
            ('8. غسل الرجلين', 'أغسل رجلي إلى الكعبين ثلاث مرات 🦶'),
          ],
        ),
      ),
      const SectionItem(
        title: 'تعليم الصلاة',
        subtitle: 'كيف نصلي؟',
        icon: Icons.mosque,
        color: Color(0xFF3A86FF),
        page: GuideScreen(
          title: 'تعليم الصلاة',
          accentColor: Color(0xFF3A86FF),
          steps: [
            ('1. استقبال القبلة', 'أقف متجهاً نحو الكعبة بهدوء 🕋'),
            ('2. تكبيرة الإحرام', 'أرفع يدي وأقول: الله أكبر 🙌'),
            ('3. القراءة', 'أقرأ الفاتحة وسورة قصيرة بخشوع 📖'),
            ('4. الركوع', 'أنحني وأقول: سبحان ربي العظيم 🙏'),
            ('5. السجود', 'أسجد على الأرض وأقول: سبحان ربي الأعلى 🌟'),
            ('6. التشهد والسلام', 'أجلس للتشهد ثم أسلم يميناً ويساراً 🕊️'),
          ],
        ),
      ),
      const SectionItem(
        title: 'الصيام',
        subtitle: 'لماذا نصوم؟',
        icon: Icons.nights_stay,
        color: Color(0xFF6A4C93),
        page: GuideScreen(
          title: 'تعليم الصيام',
          accentColor: Color(0xFF6A4C93),
          steps: [
            ('ما هو الصيام؟', 'أن نمتنع عن الأكل والشرب من الفجر إلى المغرب 🌙'),
            ('لماذا نصوم؟', 'لنطيع الله ونتعلم الصبر والرحمة ❤️'),
            ('آداب الصيام', 'نقول كلاماً جميلاً ونساعد الآخرين 🤝'),
            ('وقت الإفطار', 'نفطر عند المغرب ونقول دعاء الإفطار 🌴'),
          ],
        ),
      ),
      const SectionItem(
        title: 'نصائح جميلة',
        subtitle: 'عادات صحية وسلوك',
        icon: Icons.lightbulb,
        color: Color(0xFFFFB703),
        page: TipsScreen(),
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
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.92),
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
                      Icon(Icons.school, color: Color(0xFF0096C7), size: 30),
                      SizedBox(width: 10),
                      Text(
                        'مدرستي الخاصة',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF023047),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'أهلاً يا بطل! اختر مغامرتك اليوم 🌟',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF334155),
                  ),
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: GridView.builder(
                    itemCount: sections.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.02,
                    ),
                    itemBuilder: (context, index) {
                      final item = sections[index];
                      return InkWell(
                        borderRadius: BorderRadius.circular(22),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => Directionality(
                                textDirection: TextDirection.rtl,
                                child: item.page,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: item.color,
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: [
                              BoxShadow(
                                color: item.color.withValues(alpha: 0.32),
                                blurRadius: 8,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.24),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  item.icon,
                                  size: 34,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                item.title,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                item.subtitle,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withValues(alpha: 0.92),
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
      ('أ', 'أرنب', '🐰'),
      ('ب', 'بطة', '🦆'),
      ('ت', 'تفاحة', '🍎'),
      ('ث', 'ثعلب', '🦊'),
      ('ج', 'جمل', '🐪'),
      ('ح', 'حصان', '🐎'),
      ('خ', 'خروف', '🐑'),
      ('د', 'دب', '🐻'),
      ('ذ', 'ذرة', '🌽'),
      ('ر', 'رمان', '🫐'),
      ('ز', 'زهرة', '🌸'),
      ('س', 'سمكة', '🐟'),
      ('ش', 'شمس', '☀️'),
      ('ص', 'صاروخ', '🚀'),
      ('ض', 'ضفدع', '🐸'),
      ('ط', 'طائرة', '✈️'),
      ('ظ', 'ظبي', '🦌'),
      ('ع', 'عصفور', '🐦'),
      ('غ', 'غيمة', '☁️'),
      ('ف', 'فيل', '🐘'),
      ('ق', 'قمر', '🌙'),
      ('ك', 'كتاب', '📚'),
      ('ل', 'ليمون', '🍋'),
      ('م', 'موز', '🍌'),
      ('ن', 'نجمة', '⭐'),
      ('هـ', 'هدهد', '🕊️'),
      ('و', 'وردة', '🌹'),
      ('ي', 'يد', '✋'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('الحروف العربية')),
      body: GridView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: letters.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          final (letter, word, emoji) = letters[index];
          return InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        letter,
                        style: const TextStyle(
                          fontSize: 56,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFE65100),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(emoji, style: const TextStyle(fontSize: 54)),
                      const SizedBox(height: 8),
                      Text(
                        word,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
            child: Card(
              color: const Color(0xFFFFF3E0),
              child: Center(
                child: Text(
                  letter,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFE65100),
                  ),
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
    const letters = [
      ('A', 'Apple', '🍎'),
      ('B', 'Ball', '⚽'),
      ('C', 'Cat', '🐱'),
      ('D', 'Duck', '🦆'),
      ('E', 'Elephant', '🐘'),
      ('F', 'Fish', '🐟'),
      ('G', 'Grape', '🍇'),
      ('H', 'House', '🏠'),
      ('I', 'Ice cream', '🍨'),
      ('J', 'Juice', '🧃'),
      ('K', 'Kite', '🪁'),
      ('L', 'Lion', '🦁'),
      ('M', 'Moon', '🌙'),
      ('N', 'Nest', '🪺'),
      ('O', 'Orange', '🍊'),
      ('P', 'Penguin', '🐧'),
      ('Q', 'Queen', '👑'),
      ('R', 'Rainbow', '🌈'),
      ('S', 'Sun', '☀️'),
      ('T', 'Tree', '🌳'),
      ('U', 'Umbrella', '☂️'),
      ('V', 'Van', '🚐'),
      ('W', 'Whale', '🐳'),
      ('X', 'Xylophone', '🎹'),
      ('Y', 'Yo-yo', '🪀'),
      ('Z', 'Zebra', '🦓'),
    ];

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: const Text('English Letters')),
        body: GridView.builder(
          padding: const EdgeInsets.all(14),
          itemCount: letters.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            final (letter, word, emoji) = letters[index];
            return InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          letter,
                          style: const TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0277BD),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(emoji, style: const TextStyle(fontSize: 54)),
                        const SizedBox(height: 8),
                        Text(
                          word,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              child: Card(
                color: const Color(0xFFE1F5FE),
                child: Center(
                  child: Text(
                    letter,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0277BD),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class NumbersScreen extends StatelessWidget {
  const NumbersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الأرقام (1 - 10)')),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: 10,
        itemBuilder: (context, index) {
          final number = index + 1;
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            color: const Color(0xFFE8F5E9),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xFF2A9D8F),
                child: Text(
                  '$number',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                'الرقم $number',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                List.filled(number, '⭐').join(' '),
                style: const TextStyle(fontSize: 18),
              ),
            ),
          );
        },
      ),
    );
  }
}

class ColorsAndShapesScreen extends StatelessWidget {
  const ColorsAndShapesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const items = [
      ('أحمر', 'قلب أحمر ❤️', Color(0xFFE63946)),
      ('أزرق', 'بحر أزرق 🌊', Color(0xFF1D3557)),
      ('أصفر', 'شمس صفراء ☀️', Color(0xFFF4A261)),
      ('أخضر', 'شجرة خضراء 🌳', Color(0xFF2A9D8F)),
      ('بنفسجي', 'زهرة بنفسجية 💜', Color(0xFF7209B7)),
      ('برتقالي', 'برتقالة 🍊', Color(0xFFF77F00)),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('الألوان والأشكال')),
      body: GridView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemBuilder: (context, index) {
          final (name, example, color) = items[index];
          return Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
        
                const SizedBox(height: 8),
                Text(
                  example,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.white),
                ),
              ],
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
    QuizQuestion(
      question: 'ماذا نقول قبل الوضوء؟',
      options: ['بسم الله', 'شكراً', 'مع السلامة'],
      answer: 'بسم الله',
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

  void _resetGame() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'نقاطك: $_score ⭐',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'سؤال ${_currentIndex + 1}/${_questions.length}',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Card(
              color: const Color(0xFFF3E5F5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Text(
                  q.question,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ...q.options.map(
              (opt) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: () => _checkAnswer(opt),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7209B7),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(opt, style: const TextStyle(fontSize: 21)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _feedback,
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton.icon(
                  onPressed: _resetGame,
                  icon: const Icon(Icons.refresh),
                  label: const Text('إعادة اللعب'),
                ),
                ElevatedButton.icon(
                  onPressed: _nextQuestion,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('السؤال التالي'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AzkarScreen extends StatefulWidget {
  const AzkarScreen({super.key});

  @override
  State<AzkarScreen> createState() => _AzkarScreenState();
}

class _AzkarScreenState extends State<AzkarScreen> {
  final List<(String, String, int)> _azkar = [
    (
      'ذكر الصباح',
      'أصبحنا وأصبح الملك لله، والحمد لله.',
      1,
    ),
    (
      'ذكر المساء',
      'أمسينا وأمسى الملك لله، والحمد لله.',
      1,
    ),
    (
      'الاستعاذة',
      'أعوذ بكلمات الله التامات من شر ما خلق.',
      3,
    ),
    (
      'الرضا بالله',
      'رضيت بالله رباً، وبالإسلام ديناً، وبمحمد ﷺ نبياً.',
      3,
    ),
  ];

  late final List<int> _counts = List<int>.filled(_azkar.length, 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('أذكار الصباح والمساء')),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: _azkar.length,
        itemBuilder: (context, index) {
          final (title, text, target) = _azkar[index];
          final current = _counts[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            color: const Color(0xFFFFF8E1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFB45309),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(text, style: const TextStyle(fontSize: 17)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('التكرار: $current / $target'),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _counts[index]++;
                          });
                        },
                        child: const Text('سبّح / اقرأ'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class GuideScreen extends StatelessWidget {
  final String title;
  final Color accentColor;
  final List<(String, String)> steps;

  const GuideScreen({
    super.key,
    required this.title,
    required this.accentColor,
    required this.steps,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: steps.length,
        itemBuilder: (context, index) {
          final (stepTitle, stepDesc) = steps[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: CircleAvatar(
                backgroundColor: accentColor,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                stepTitle,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(stepDesc, style: const TextStyle(fontSize: 15)),
              ),
            ),
          );
        },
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

