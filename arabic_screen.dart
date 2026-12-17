import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../data/arabic_letters_data.dart';
import '../models/arabic_letter.dart';
import '../theme/app_theme.dart';

class ArabicScreen extends StatefulWidget {
  const ArabicScreen({super.key});

  @override
  State<ArabicScreen> createState() => _ArabicScreenState();
}

class _ArabicScreenState extends State<ArabicScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  int _selectedIndex = 0;
  bool _isPlayingSong = false;
  int _earnedStars = 0;

  ArabicLetter get _currentLetter => arabicLetters[_selectedIndex];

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
      await _audioPlayer.play(AssetSource(_currentLetter.letterSoundAsset));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('نطق حرف: ${_currentLetter.letter} (${_currentLetter.exampleWord})'),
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
          content: Text('أنشودة ${_currentLetter.letter}: ${_currentLetter.songPreviewText}'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _selectLetter(int index) async {
    await _audioPlayer.stop();
    setState(() {
      _selectedIndex = index;
      _isPlayingSong = false;
    });
    await _playLetterSound();
  }

  @override
  Widget build(BuildContext context) {
    final letter = _currentLetter;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: letter.accentColor.withValues(alpha: 0.15),
          title: const Text('حروفي العربية وأناشيدي', style: TextStyle(fontWeight: FontWeight.w800)),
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
                        Text(letter.letter, style: TextStyle(fontSize: 88, fontWeight: FontWeight.w900, color: letter.accentColor, height: 1.1)),
                        const SizedBox(height: 6),
                        Text(letter.exampleWord, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                        const SizedBox(height: 12),
                        Text(letter.songPreviewText, textAlign: TextAlign.center, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.textDark.withValues(alpha: 0.75))),
                        const SizedBox(height: 20),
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
                                label: Text(_isPlayingSong ? 'إيقاف الأنشودة' : 'أنشودة الحرف', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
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
                  itemCount: arabicLetters.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final item = arabicLetters[index];
                    final isSelected = index == _selectedIndex;
                    return GestureDetector(
                      onTap: () => _selectLetter(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: 64,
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
