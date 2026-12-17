import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../data/english_letters_data.dart';
import '../models/english_letter.dart';
import '../theme/app_theme.dart';

class EnglishScreen extends StatefulWidget {
  const EnglishScreen({super.key});

  @override
  State<EnglishScreen> createState() => _EnglishScreenState();
}

class _EnglishScreenState extends State<EnglishScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  int _selectedIndex = 0;
  bool _isPlayingSong = false;
  int _earnedStars = 0;

  EnglishLetter get _currentLetter => englishLetters[_selectedIndex];

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _playLetterSound() async {
    await _audioPlayer.stop();
    setState(() {
      _isPlayingSong = false;
      _earnedStars += 1;
    });
    try {
      await _audioPlayer.play(AssetSource(_currentLetter.soundAsset));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${_currentLetter.letter} - ${_currentLetter.word} (${_currentLetter.meaningAr})'),
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  Future<void> _toggleSong() async {
    if (_isPlayingSong) {
      await _audioPlayer.stop();
      setState(() => _isPlayingSong = false);
      return;
    }

    await _audioPlayer.stop();
    setState(() {
      _isPlayingSong = true;
      _earnedStars += 1;
    });

    try {
      await _audioPlayer.play(AssetSource(_currentLetter.songAsset));
      _audioPlayer.onPlayerComplete.first.then((_) {
        if (mounted) {
          setState(() => _isPlayingSong = false);
        }
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Song: ${_currentLetter.letter} is for ${_currentLetter.word}!'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final letter = _currentLetter;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: letter.accentColor.withValues(alpha: 0.15),
          title: const Text('الإنجليزي (ABC)', style: TextStyle(fontWeight: FontWeight.w800)),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  const Icon(Icons.star_rounded, color: AppTheme.starGold, size: 28),
                  const SizedBox(width: 4),
                  Text('$_earnedStars', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                ],
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: letter.accentColor, width: 3),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(letter.emoji, style: const TextStyle(fontSize: 64)),
                        const SizedBox(height: 8),
                        Text(
                          '${letter.letter} ${letter.letter.toLowerCase()}',
                          style: TextStyle(fontSize: 78, fontWeight: FontWeight.w900, color: letter.accentColor),
                        ),
                        const SizedBox(height: 4),
                        Text(letter.word, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                        Text(letter.meaningAr, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: AppTheme.textDark.withValues(alpha: 0.7))),
                        const SizedBox(height: 22),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: _playLetterSound,
                                icon: const Icon(Icons.volume_up_rounded, size: 28),
                                label: const Text('انطق الحرف', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: letter.accentColor,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: _toggleSong,
                                icon: Icon(_isPlayingSong ? Icons.stop_circle_rounded : Icons.music_note_rounded, size: 28),
                                label: Text(_isPlayingSong ? 'إيقاف' : 'الأنشودة', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.starGold,
                                  foregroundColor: AppTheme.textDark,
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 82,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  itemCount: englishLetters.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final item = englishLetters[index];
                    final isSelected = index == _selectedIndex;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedIndex = index;
                          _isPlayingSong = false;
                        });
                        _playLetterSound();
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: 60,
                        decoration: BoxDecoration(
                          color: isSelected ? item.accentColor : Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: item.accentColor, width: 2.5),
                        ),
                        child: Center(
                          child: Text(item.letter, style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: isSelected ? Colors.white : item.accentColor)),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
