import 'package:flutter/foundation.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_tts/flutter_tts.dart';

class VoiceService {
  VoiceService._();
  static final VoiceService instance = VoiceService._();

  final FlutterTts _tts = FlutterTts();
  final AudioPlayer _player = AudioPlayer();
  bool _initialized = false;
  bool _isSequenceRunning = false;

  Future<void> init() async {
    if (_initialized) return;
    await _tts.setLanguage('ar-SA');
    await _tts.setSpeechRate(0.42);
    await _tts.setPitch(1.1);
    await _tts.awaitSpeakCompletion(true);
    _initialized = true;
  }

  Future<void> speakArabic(String text) async {
    _isSequenceRunning = false;
    await init();
    await _player.stop();
    await _tts.stop();
    await _tts.speak(text);
  }

  Future<void> speakEnglish(String text) async {
    _isSequenceRunning = false;
    await init();
    await _player.stop();
    await _tts.stop();
    await _tts.setLanguage('en-US');
    await _tts.speak(text);
    await _tts.setLanguage('ar-SA');
  }

  Future<bool> playAssetChant(String assetRelativePath) async {
    try {
      _isSequenceRunning = false;
      await _tts.stop();
      await _player.stop();
      await _player.play(AssetSource(assetRelativePath));
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> speakSequence(
    List<String> lines, {
    void Function(int index)? onStepStart,
    VoidCallback? onComplete,
  }) async {
    await init();
    await _player.stop();
    await _tts.stop();
    _isSequenceRunning = true;

    for (var i = 0; i < lines.length; i++) {
      if (!_isSequenceRunning) break;
      onStepStart?.call(i);
      await _tts.speak(lines[i]);
    }

    _isSequenceRunning = false;
    onComplete?.call();
  }

  Future<void> stopAll() async {
    _isSequenceRunning = false;
    await _tts.stop();
    await _player.stop();
  }
}

