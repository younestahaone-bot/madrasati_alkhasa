import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class _SurahItem {
  final String name;
  final List<String> verses;
  const _SurahItem({required this.name, required this.verses});
}

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  final List<_SurahItem> _surahs = const [
    _SurahItem(
      name: 'سورة الفاتحة',
      verses: [
        'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
        'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ',
        'الرَّحْمَٰنِ الرَّحِيمِ',
        'مَالِكِ يَوْمِ الدِّينِ',
        'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ',
        'اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ',
        'صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ',
      ],
    ),
    _SurahItem(
      name: 'سورة الإخلاص',
      verses: [
        'قُلْ هُوَ اللَّهُ أَحَدٌ',
        'اللَّهُ الصَّمَدُ',
        'لَمْ يَلِدْ وَلَمْ يُولَدْ',
        'وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ',
      ],
    ),
    _SurahItem(
      name: 'سورة الكوثر',
      verses: [
        'إِنَّا أَعْطَيْنَاكَ الْكَوْثَرَ',
        'فَصَلِّ لِرَبِّكَ وَانْحَرْ',
        'إِنَّ شَانِئَكَ هُوَ الْأَبْتَرُ',
      ],
    ),
    _SurahItem(
      name: 'سورة الفلق',
      verses: [
        'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ',
        'مِنْ شَرِّ مَا خَلَقَ',
        'وَمِنْ شَرِّ غَاسِقٍ إِذَا وَقَبَ',
        'وَمِنْ شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ',
        'وَمِنْ شَرِّ حَاسِدٍ إِذَا حَسَدَ',
      ],
    ),
    _SurahItem(
      name: 'سورة الناس',
      verses: [
        'قُلْ أَعُوذُ بِرَبِّ النَّاسِ',
        'مَلِكِ النَّاسِ',
        'إِلَٰهِ النَّاسِ',
        'مِنْ شَرِّ الْوَسْوَاسِ الْخَنَّاسِ',
        'الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ',
        'مِنَ الْجِنَّةِ وَالنَّاسِ',
      ],
    ),
  ];

  int _selectedSurahIndex = 0;
  int _selectedVerseIndex = 0;
  int _stars = 0;

  @override
  Widget build(BuildContext context) {
    final surah = _surahs[_selectedSurahIndex];
    final verse = surah.verses[_selectedVerseIndex];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFFDCFCE7),
          title: const Text('القرآن الكريم والتحفيظ', style: TextStyle(fontWeight: FontWeight.w800)),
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
          child: Column(
            children: [
              SizedBox(
                height: 58,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  itemCount: _surahs.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final isSelected = index == _selectedSurahIndex;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedSurahIndex = index;
                          _selectedVerseIndex = 0;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFF16A34A) : Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: const Color(0xFF16A34A), width: 2),
                        ),
                        child: Center(
                          child: Text(
                            _surahs[index].name,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: isSelected ? Colors.white : const Color(0xFF16A34A),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: const Color(0xFF16A34A), width: 3),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(surah.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF16A34A))),
                        const SizedBox(height: 16),
                        Text(
                          verse,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800, height: 1.7, color: AppTheme.textDark),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          'الآية ${_selectedVerseIndex + 1} من ${surah.verses.length}',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textDark.withValues(alpha: 0.7)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          setState(() => _stars += 1);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('أحسنت! كرر الآية للحفظ 🌿'), duration: Duration(seconds: 1)),
                          );
                        },
                        icon: const Icon(Icons.replay_rounded, size: 26),
                        label: const Text('كرّر الآية', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.starGold,
                          foregroundColor: AppTheme.textDark,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          setState(() {
                            _stars += 1;
                            if (_selectedVerseIndex < surah.verses.length - 1) {
                              _selectedVerseIndex += 1;
                            } else {
                              _selectedVerseIndex = 0;
                            }
                          });
                        },
                        icon: const Icon(Icons.arrow_back_rounded, size: 26),
                        label: const Text('الآية التالية', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF16A34A),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
