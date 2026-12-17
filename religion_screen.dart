import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class _ReligionTopic {
  final String title;
  final String emoji;
  final List<String> steps;
  const _ReligionTopic({required this.title, required this.emoji, required this.steps});
}

class ReligionScreen extends StatefulWidget {
  const ReligionScreen({super.key});

  @override
  State<ReligionScreen> createState() => _ReligionScreenState();
}

class _ReligionScreenState extends State<ReligionScreen> {
  final List<_ReligionTopic> _topics = const [
    _ReligionTopic(
      title: 'الوضوء',
      emoji: '💧',
      steps: [
        '1. النية وقول: بسم الله',
        '2. غسل الكفين 3 مرات',
        '3. المضمضة والاستنشاق 3 مرات',
        '4. غسل الوجه 3 مرات',
        '5. غسل اليدين إلى المرفقين 3 مرات',
        '6. مسح الرأس والأذنين مرة واحدة',
        '7. غسل الرجلين إلى الكعبين 3 مرات',
      ],
    ),
    _ReligionTopic(
      title: 'الصلاة',
      emoji: '🕌',
      steps: [
        '1. الوضوء واستقبال القبلة',
        '2. تكبيرة الإحرام: الله أكبر',
        '3. قراءة سورة الفاتحة وسورة قصيرة',
        '4. الركوع وقول: سبحان ربي العظيم',
        '5. الاعتدال: سمع الله لمن حمده',
        '6. السجود وقول: سبحان ربي الأعلى',
        '7. التشهد والسلام يميناً ويساراً',
      ],
    ),
    _ReligionTopic(
      title: 'الصوم',
      emoji: '🌙',
      steps: [
        '1. الصوم في شهر رمضان المبارك',
        '2. نتسحر قبل الفجر بنية الصيام',
        '3. نمتنع عن الأكل والشرب من الفجر للمغرب',
        '4. نكثر من الدعاء والأخلاق الجميلة',
        '5. نفطر عند أذان المغرب ونحمد الله',
      ],
    ),
    _ReligionTopic(
      title: 'فرائض الحج',
      emoji: '🕋',
      steps: [
        '1. الإحرام (النية ولبس ملابس الإحرام)',
        '2. الوقوف بعرفة',
        '3. طواف الإفاضة حول الكعبة',
        '4. السعي بين الصفا والمروة',
      ],
    ),
  ];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final topic = _topics[_selectedIndex];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFFF3E8FF),
          title: const Text('ديني الجميل', style: TextStyle(fontWeight: FontWeight.w800)),
        ),
        body: SafeArea(
          child: Column(
            children: [
              SizedBox(
                height: 58,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  itemCount: _topics.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final isSelected = index == _selectedIndex;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedIndex = index),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFF7E22CE) : Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: const Color(0xFF7E22CE), width: 2),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(_topics[index].emoji, style: const TextStyle(fontSize: 18)),
                            const SizedBox(width: 6),
                            Text(
                              _topics[index].title,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: isSelected ? Colors.white : const Color(0xFF7E22CE),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: topic.steps.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFF7E22CE).withValues(alpha: 0.35), width: 2),
                      ),
                      child: Text(
                        topic.steps[index],
                        style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: AppTheme.textDark),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
