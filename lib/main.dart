import 'package:flutter/material.dart';
import 'services/voice_service.dart';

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
        subtitle: 'نطق + أناشيد',
        icon: Icons.abc,
        color: Color(0xFFFF7B54),
        page: ArabicLettersScreen(),
      ),
      const SectionItem(
        title: 'English Letters',
        subtitle: 'A B C + Chant',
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
        subtitle: 'أذكار ناطقة كثيرة',
        icon: Icons.wb_sunny,
        color: Color(0xFFF4A261),
        page: AzkarScreen(),
      ),
      const SectionItem(
        title: 'تعليم الوضوء',
        subtitle: 'خطوات ناطقة',
        icon: Icons.water_drop,
        color: Color(0xFF0096C7),
        page: GuideScreen(
          title: 'تعليم الوضوء',
          accentColor: Color(0xFF0096C7),
          steps: [
            ('1. النية', 'أنوي الوضوء في قلبي للصلاة 🤍'),
            ('2. التسمية', 'أقول: بسم الله الرحمن الرحيم ✨'),
            ('3. غسل الكفين', 'اغسل كفي ثلاث مرات بالماء 🖐️'),
            ('4. المضمضة والاستنشاق', 'أتمضمض وأستنشق ثلاث مرات 💧'),
            ('5. غسل الوجه', 'اغسل وجهي كاملاً ثلاث مرات 😊'),
            ('6. غسل اليدين', 'اغسل يديك إلى المرفقين ثلاث مرات 👐'),
            ('7. مسح الرأس والأذنين', 'امسح رأسك وأذنيك مرة واحدة 🧢'),
            ('8. غسل الرجلين', 'اغسل رجليك إلى الكعبين ثلاث مرات 🦶'),
          ],
        ),
      ),
      const SectionItem(
        title: 'تعليم الصلاة',
        subtitle: 'كيف نصلي بالصوت؟',
        icon: Icons.mosque,
        color: Color(0xFF3A86FF),
        page: GuideScreen(
          title: 'تعليم الصلاة',
          accentColor: Color(0xFF3A86FF),
          steps: [
            ('1. استقبال القبلة', 'أقف متجهاً نحو الكعبة بهدوء 🕋'),
            ('2. تكبيرة الإحرام', 'ارفع يديك وقل: الله أكبر 🙌'),
            ('3. القراءة', 'اقرأ الفاتحة وسورة قصيرة بخشوع 📖'),
            ('4. الركوع', 'انحنِ وقل: سبحان ربي العظيم 🙏'),
            ('5. السجود', 'اسجد على الأرض وقل: سبحان ربي الأعلى 🌟'),
            ('6. التشهد والسلام', 'اجلس للتشهد ثم سلم يميناً ويساراً 🕊️'),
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
      ('أ', 'أرنب', '🐰', 'audio/ar_alif.mp3'),
      ('ب', 'بطة', '🦆', 'audio/ar_baa.mp3'),
      ('ت', 'تفاحة', '🍎', 'audio/ar_taa.mp3'),
      ('ث', 'ثعلب', '🦊', 'audio/ar_thaa.mp3'),
      ('ج', 'جمل', '🐪', 'audio/ar_jeem.mp3'),
      ('ح', 'حصان', '🐎', 'audio/ar_haa.mp3'),
      ('خ', 'خروف', '🐑', 'audio/ar_khaa.mp3'),
      ('د', 'دب', '🐻', 'audio/ar_dal.mp3'),
      ('ذ', 'ذرة', '🌽', 'audio/ar_dhal.mp3'),
      ('ر', 'رمان', '🫐', 'audio/ar_raa.mp3'),
      ('ز', 'زهرة', '🌸', 'audio/ar_zay.mp3'),
      ('س', 'سمكة', '🐟', 'audio/ar_seen.mp3'),
      ('ش', 'شمس', '☀️', 'audio/ar_sheen.mp3'),
      ('ص', 'صاروخ', '🚀', 'audio/ar_sad.mp3'),
      ('ض', 'ضفدع', '🐸', 'audio/ar_dad.mp3'),
      ('ط', 'طائرة', '✈️', 'audio/ar_taa2.mp3'),
      ('ظ', 'ظبي', '🦌', 'audio/ar_dhaa.mp3'),
      ('ع', 'عصفور', '🐦', 'audio/ar_ain.mp3'),
      ('غ', 'غيمة', '☁️', 'audio/ar_ghain.mp3'),
      ('ف', 'فيل', '🐘', 'audio/ar_faa.mp3'),
      ('ق', 'قمر', '🌙', 'audio/ar_qaf.mp3'),
      ('ك', 'كتاب', '📚', 'audio/ar_kaf.mp3'),
      ('ل', 'ليمون', '🍋', 'audio/ar_lam.mp3'),
      ('م', 'موز', '🍌', 'audio/ar_meem.mp3'),
      ('ن', 'نجمة', '⭐', 'audio/ar_noon.mp3'),
      ('هـ', 'هدهد', '🕊️', 'audio/ar_haa2.mp3'),
      ('و', 'وردة', '🌹', 'audio/ar_waw.mp3'),
      ('ي', 'يد', '✋', 'audio/ar_yaa.mp3'),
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
          final (letter, word, emoji, chantPath) = letters[index];
          return InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () {
              VoiceService.instance.speakArabic('حرف $letter، $word');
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
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () => VoiceService.instance
                                .speakArabic('حرف $letter، $word'),
                            icon: const Icon(Icons.volume_up),
                            label: const Text('نطق'),
                          ),
                          OutlinedButton.icon(
                            onPressed: () async {
                              final ok = await VoiceService.instance
                                  .playAssetChant(chantPath);
                              if (!ok && context.mounted) {
                                                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'أضف ملف الأنشودة في assets/$chantPath لتشغيله',
                                    ),
                                  ),
                                );
                              }
                            },
                            icon: const Icon(Icons.music_note),
                            label: const Text('أنشودة الحرف'),
                          ),
                        ],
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
      ('A', 'Apple', '🍎', 'audio/en_a.mp3'),
      ('B', 'Ball', '⚽', 'audio/en_b.mp3'),
      ('C', 'Cat', '🐱', 'audio/en_c.mp3'),
      ('D', 'Duck', '🦆', 'audio/en_d.mp3'),
      ('E', 'Elephant', '🐘', 'audio/en_e.mp3'),
      ('F', 'Fish', '🐟', 'audio/en_f.mp3'),
      ('G', 'Grape', '🍇', 'audio/en_g.mp3'),
      ('H', 'House', '🏠', 'audio/en_h.mp3'),
      ('I', 'Ice cream', '🍨', 'audio/en_i.mp3'),
      ('J', 'Juice', '🧃', 'audio/en_j.mp3'),
      ('K', 'Kite', '🪁', 'audio/en_k.mp3'),
      ('L', 'Lion', '🦁', 'audio/en_l.mp3'),
      ('M', 'Moon', '🌙', 'audio/en_m.mp3'),
      ('N', 'Nest', '🪺', 'audio/en_n.mp3'),
      ('O', 'Orange', '🍊', 'audio/en_o.mp3'),
      ('P', 'Penguin', '🐧', 'audio/en_p.mp3'),
      ('Q', 'Queen', '👑', 'audio/en_q.mp3'),
      ('R', 'Rainbow', '🌈', 'audio/en_r.mp3'),
      ('S', 'Sun', '☀️', 'audio/en_s.mp3'),
      ('T', 'Tree', '🌳', 'audio/en_t.mp3'),
      ('U', 'Umbrella', '☂️', 'audio/en_u.mp3'),
      ('V', 'Van', '🚐', 'audio/en_v.mp3'),
      ('W', 'Whale', '🐳', 'audio/en_w.mp3'),
      ('X', 'Xylophone', '🎹', 'audio/en_x.mp3'),
      ('Y', 'Yo-yo', '🪀', 'audio/en_y.mp3'),
      ('Z', 'Zebra', '🦓', 'audio/en_z.mp3'),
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
            final (letter, word, emoji, chantPath) = letters[index];
            return InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () {
                VoiceService.instance.speakEnglish('$letter for $word');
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
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          alignment: WrapAlignment.center,
                          children: [
                            ElevatedButton.icon(
                              onPressed: () => VoiceService.instance
                                  .speakEnglish('$letter for $word'),
                              icon: const Icon(Icons.volume_up),
                              label: const Text('Speak'),
                            ),
                            OutlinedButton.icon(
                              onPressed: () async {
                                final ok = await VoiceService.instance
                                    .playAssetChant(chantPath);
                                if (!ok && context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Add chant file at assets/$chantPath',
                                      ),
                                    ),
                                  );
                                }
                              },
                              icon: const Icon(Icons.music_note),
                              label: const Text('Chant'),
                            ),
                          ],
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
              onTap: () => VoiceService.instance.speakArabic('الرقم $number'),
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
              trailing: const Icon(Icons.volume_up, color: Color(0xFF2A9D8F)),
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
          return InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => VoiceService.instance.speakArabic('لون $name، $example'),
            child: Container(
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
        VoiceService.instance.speakArabic('برافو عليك، إجابة صحيحة');
      } else {
        _feedback = 'حاول مرة أخرى يا بطل 😊';
        VoiceService.instance.speakArabic('حاول مرة أخرى يا بطل');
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
    ('ذكر الصباح', 'أصبحنا وأصبح الملك لله، والحمد لله.', 1),
    ('ذكر المساء', 'أمسينا وأمسى الملك لله، والحمد لله.', 1),
    ('الاستعاذة', 'أعوذ بكلمات الله التامات من شر ما خلق.', 3),
    ('الرضا بالله', 'رضيت بالله رباً، وبالإسلام ديناً، وبمحمد ﷺ نبياً.', 3),
    ('دعاء الاستيقاظ', 'الحمد لله الذي أحيانا بعد ما أماتنا وإليه النشور.', 1),
    ('دعاء النوم', 'باسمك اللهم أموت وأحيا.', 1),
    ('قبل الطعام', 'بسم الله.', 1),
    ('بعد الطعام', 'الحمد لله الذي أطعمني هذا ورزقنيه من غير حول مني ولا قوة.', 1),
    ('دخول الخلاء', 'اللهم إني أعوذ بك من الخبث والخبائث.', 1),
    ('الخروج من الخلاء', 'غفرانك.', 1),
    ('دعاء السفر', 'سبحان الذي سخر لنا هذا وما كنا له مقرنين وإنا إلى ربنا لمنقلبون.', 1),
    ('التسبيح', 'سبحان الله وبحمده.', 3),
  ];

  late final List<int> _counts = List<int>.filled(_azkar.length, 0);

  @override
  void dispose() {
    VoiceService.instance.stopAll();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('أذكار الصباح والمساء'),
        actions: [
          IconButton(
            onPressed: VoiceService.instance.stopAll,
            icon: const Icon(Icons.stop_circle_outlined),
            tooltip: 'إيقاف الصوت',
          ),
        ],
      ),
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
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () {
                VoiceService.instance.speakArabic(text);
                setState(() {
                  _counts[index]++;
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFB45309),
                          ),
                        ),
                        const Icon(Icons.volume_up, color: Color(0xFFB45309)),
                      ],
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
                            VoiceService.instance.speakArabic(text);
                            setState(() {
                              _counts[index]++;
                            });
                          },
                          child: const Text('استمع وسبّح'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class GuideScreen extends StatefulWidget {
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
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {
  int? _activeStep;

  @override
  void dispose() {
    VoiceService.instance.stopAll();
    super.dispose();
  }

  Future<void> _playAll() async {
    final lines =
        widget.steps.map((s) => '${s.$1}. ${s.$2}').toList(growable: false);
    await VoiceService.instance.speakSequence(
      lines,
      onStepStart: (i) {
        if (mounted) setState(() => _activeStep = i);
      },
      onComplete: () {
        if (mounted) setState(() => _activeStep = null);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            onPressed: _playAll,
            icon: const Icon(Icons.play_circle_fill),
            tooltip: 'تشغيل الكل بالترتيب',
          ),
          IconButton(
            onPressed: () {
              VoiceService.instance.stopAll();
              setState(() => _activeStep = null);
            },
            icon: const Icon(Icons.stop),
            tooltip: 'إيقاف',
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: widget.steps.length,
        itemBuilder: (context, index) {
          final (stepTitle, stepDesc) = widget.steps[index];
          final isPlaying = _activeStep == index;
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            color: isPlaying
                ? widget.accentColor.withValues(alpha: 0.14)
                : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              onTap: () {
                setState(() => _activeStep = index);
                VoiceService.instance.speakArabic('$stepTitle. $stepDesc');
              },
              leading: CircleAvatar(
                backgroundColor: widget.accentColor,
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
              trailing: IconButton(
                icon: Icon(
                  isPlaying ? Icons.graphic_eq : Icons.volume_up,
                  color: widget.accentColor,
                ),
                onPressed: () {
                  setState(() => _activeStep = index);
                  VoiceService.instance.speakArabic('$stepTitle. $stepDesc');
                },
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
              onTap: () => VoiceService.instance.speakArabic('$title. $body'),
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
              trailing: const Icon(Icons.volume_up, color: Color(0xFFB45309)),
            ),
          );
        },
      ),
    );
  }
}
class ChantItem {
  final String title;
  final String subtitle;
  final String emoji;
  final String assetPath; // relative to assets/ for AssetSource
  final String lyricsPreview;

  const ChantItem({
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.assetPath,
    required this.lyricsPreview,
  });
}

class ChantsScreen extends StatefulWidget {
  const ChantsScreen({super.key});

  @override
  State<ChantsScreen> createState() => _ChantsScreenState();
}

class _ChantsScreenState extends State<ChantsScreen> {
  String? _playingAsset;

  static const List<ChantItem> _chants = [
    ChantItem(
      title: 'طلع البدر يا قمر',
      subtitle: 'موسيقى هادئة لوقت النوم',
      emoji: '🌙',
      assetPath: 'audio/chants/moon.mp3',
      lyricsPreview: 'يا قمرنا الجميل، نورك يملا الليل...',
    ),
    ChantItem(
      title: 'ألوان قوس المطر',
      subtitle: 'إيقاع خفيف لتعلم الألوان',
      emoji: '🌈',
      assetPath: 'audio/chants/rainbow.mp3',
      lyricsPreview: 'أحمر وأصفر وأخضر، في السماء ننظر...',
    ),
    ChantItem(
      title: 'صباح الخير يا أصحابي',
      subtitle: 'بداية يوم نشيط',
      emoji: '☀️',
      assetPath: 'audio/chants/morning.mp3',
      lyricsPreview: 'صحينا بدري نغسل إيدينا، ونبتسم دايماً...',
    ),
    ChantItem(
      title: 'أصدقاء الغابة',
      subtitle: 'أصوات حيوانات لطيفة',
      emoji: '🐾',
      assetPath: 'audio/chants/animals.mp3',
      lyricsPreview: 'القطة تموء والأرنب يقفز...',
    ),
  ];

  @override
  void dispose() {
    VoiceService.instance.stopAll();
    super.dispose();
  }

  Future<void> _toggleChant(ChantItem item) async {
    if (_playingAsset == item.assetPath) {
      await VoiceService.instance.stopAll();
      if (mounted) setState(() => _playingAsset = null);
      return;
    }

    final ok = await VoiceService.instance.playAssetChant(item.assetPath);
    if (!ok) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('ارفع ملف النشيد في assets/${item.assetPath}'),
          ),
        );
      }
      return;
    }

    if (mounted) setState(() => _playingAsset = item.assetPath);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('أناشيد الأطفال'),
        actions: [
          IconButton(
            onPressed: () async {
              await VoiceService.instance.stopAll();
              if (mounted) setState(() => _playingAsset = null);
            },
            icon: const Icon(Icons.stop_circle_outlined),
            tooltip: 'إيقاف التشغيل',
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: _chants.length,
        itemBuilder: (context, index) {
          final item = _chants[index];
          final isPlaying = _playingAsset == item.assetPath;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            color: isPlaying ? const Color(0xFFFCE7F3) : const Color(0xFFFDF4FF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: CircleAvatar(
                radius: 26,
                backgroundColor: const Color(0xFFEC4899),
                child: Text(item.emoji, style: const TextStyle(fontSize: 24)),
              ),
              title: Text(
                item.title,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.subtitle),
                    const SizedBox(height: 4),
                    Text(
                      item.lyricsPreview,
                      style: const TextStyle(fontSize: 13, color: Colors.black54),
                    ),
                  ],
                ),
              ),
              trailing: IconButton(
                icon: Icon(
                  isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
                  color: const Color(0xFFDB2777),
                  size: 38,
                ),
                onPressed: () => _toggleChant(item),
              ),
            ),
          );
        },
      ),
    );
  }
}

