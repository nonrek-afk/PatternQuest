import 'package:flutter/foundation.dart';
import 'package:audio_session/audio_session.dart';
import 'package:just_audio/just_audio.dart';
import 'dart:async' show unawaited;

class AudioController extends ChangeNotifier {
  final _music = AudioPlayer();
  final _click = AudioPlayer();
  final _wrong = AudioPlayer();

  bool musicMuted = false;
  bool soundMuted = false;
  bool _readyMusic = false;
  bool _readyClick = false;
  bool _readyWrong = false;

  Future<void> init({bool autoplay = false}) async {
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.music());
    try {
      await _music.setAsset('assets/audio/music_loop.wav');
      await _music.setLoopMode(LoopMode.all);
      await _music.setVolume(0.35);
      _readyMusic = true;
    } catch (e) { assert(() { debugPrint('Audio init (music) failed: ' + e.toString()); return true; }()); }
    try {
      await _click.setAsset('assets/audio/sfx_click.wav');
      await _click.setVolume(0.5);
      _readyClick = true;
    } catch (e) { assert(() { debugPrint('Audio init (click) failed: ' + e.toString()); return true; }()); }
    try {
      await _wrong.setAsset('assets/audio/sfx_wrong.wav');
      await _wrong.setVolume(0.5);
      _readyWrong = true;
    } catch (e) { assert(() { debugPrint('Audio init (wrong) failed: ' + e.toString()); return true; }()); }
    if (autoplay && _readyMusic && !musicMuted) {
      unawaited(_music.play());
    }
    notifyListeners();
  }

  Future<void> toggleMusic() async {
    musicMuted = !musicMuted;
    if (musicMuted) {
      await _music.pause();
    } else if (_readyMusic) {
      unawaited(_music.play());
    }
    notifyListeners();
  }

  Future<void> toggleSound() async {
    soundMuted = !soundMuted;
    notifyListeners();
  }

  Future<void> playClick() async {
    if (!soundMuted && _readyClick) {
      await _click.seek(Duration.zero);
      unawaited(_click.play());
    }
  }

  Future<void> playWrong() async {
    if (!soundMuted && _readyWrong) {
      await _wrong.seek(Duration.zero);
      unawaited(_wrong.play());
    }
  }

  Future<void> setMusicMuted(bool v) async {
    if (musicMuted == v) return;
    musicMuted = v;
    if (musicMuted) {
      await _music.pause();
    } else if (_readyMusic) {
      unawaited(_music.play());
    }
    notifyListeners();
  }

  void disposePlayers() {
    _music.dispose();
    _click.dispose();
    _wrong.dispose();
  }
}
