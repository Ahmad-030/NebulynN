import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:audio_session/audio_session.dart';

class AudioService extends ChangeNotifier {
  AudioService._internal();
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;

  late AudioPlayer _musicPlayer;
  late AudioPlayer _sfxPlayer;

  bool _musicEnabled = true;
  bool _sfxEnabled = true;
  double _musicVolume = 0.6;
  double _sfxVolume = 1.0;
  bool _initialized = false;

  bool get musicEnabled => _musicEnabled;
  bool get sfxEnabled => _sfxEnabled;
  double get musicVolume => _musicVolume;
  double get sfxVolume => _sfxVolume;

  Future<void> initAudio() async {
    if (_initialized) return;
    _initialized = true;

    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration(
      avAudioSessionCategory: AVAudioSessionCategory.playback,
      avAudioSessionCategoryOptions: AVAudioSessionCategoryOptions.mixWithOthers,
      avAudioSessionMode: AVAudioSessionMode.defaultMode,
      androidAudioAttributes: AndroidAudioAttributes(
        contentType: AndroidAudioContentType.music,
        usage: AndroidAudioUsage.media,
      ),
      androidAudioFocusGainType: AndroidAudioFocusGainType.gainTransientMayDuck,
    ));

    _musicPlayer = AudioPlayer();
    _sfxPlayer = AudioPlayer();

    await _musicPlayer.setAudioSource(
      AudioSource.asset(
        'assets/audio/music.mp3',
        tag: const MediaItem(
          id: 'nebulynn_music',
          title: 'Nebulynn Theme',
          artist: 'Orom Vtin',
          album: 'Nebulynn OST',
        ),
      ),
    );
    await _musicPlayer.setLoopMode(LoopMode.one);
    await _musicPlayer.setVolume(_musicVolume);

    if (_musicEnabled) {
      await _musicPlayer.play();
    }
  }

  Future<void> playSfx(String fileName) async {
    if (!_sfxEnabled) return;
    try {
      await _sfxPlayer.stop();
      await _sfxPlayer.setAsset('assets/audio/$fileName');
      await _sfxPlayer.setVolume(_sfxVolume);
      await _sfxPlayer.play();
    } catch (_) {}
  }

  Future<void> playPop()     => playSfx('pop.mp3');
  Future<void> playSwap()    => playSfx('swap.mp3');
  Future<void> playWin()     => playSfx('win.mp3');
  Future<void> playLose()    => playSfx('lose.mp3');
  Future<void> playPower()   => playSfx('power.mp3');
  Future<void> playCombo()   => playSfx('combo.mp3');

  Future<void> toggleMusic() async {
    _musicEnabled = !_musicEnabled;
    if (_musicEnabled) {
      await _musicPlayer.play();
    } else {
      await _musicPlayer.pause();
    }
    notifyListeners();
  }

  void toggleSfx() {
    _sfxEnabled = !_sfxEnabled;
    notifyListeners();
  }

  Future<void> setMusicVolume(double v) async {
    _musicVolume = v;
    await _musicPlayer.setVolume(v);
    notifyListeners();
  }

  void setSfxVolume(double v) {
    _sfxVolume = v;
    notifyListeners();
  }

  Future<void> pauseMusic() async => _musicPlayer.pause();
  Future<void> resumeMusic() async {
    if (_musicEnabled) await _musicPlayer.play();
  }

  @override
  void dispose() {
    _musicPlayer.dispose();
    _sfxPlayer.dispose();
    super.dispose();
  }
}
