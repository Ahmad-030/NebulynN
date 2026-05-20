// lib/shared/providers/settings_provider.dart
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  bool _musicOn = true;
  bool _sfxOn   = true;
  double _musicVol = 0.6;
  double _sfxVol   = 1.0;

  bool   get musicOn   => _musicOn;
  bool   get sfxOn     => _sfxOn;
  double get musicVol  => _musicVol;
  double get sfxVol    => _sfxVol;

  Future<void> init() async {
    final p = await SharedPreferences.getInstance();
    _musicOn  = p.getBool('musicOn')  ?? true;
    _sfxOn    = p.getBool('sfxOn')    ?? true;
    _musicVol = p.getDouble('musicVol') ?? 0.6;
    _sfxVol   = p.getDouble('sfxVol')   ?? 1.0;
    notifyListeners();
  }

  Future<void> toggleMusic() async {
    _musicOn = !_musicOn;
    final p = await SharedPreferences.getInstance();
    await p.setBool('musicOn', _musicOn);
    notifyListeners();
  }

  Future<void> toggleSfx() async {
    _sfxOn = !_sfxOn;
    final p = await SharedPreferences.getInstance();
    await p.setBool('sfxOn', _sfxOn);
    notifyListeners();
  }

  Future<void> setMusicVol(double v) async {
    _musicVol = v;
    final p = await SharedPreferences.getInstance();
    await p.setDouble('musicVol', v);
    notifyListeners();
  }

  Future<void> setSfxVol(double v) async {
    _sfxVol = v;
    final p = await SharedPreferences.getInstance();
    await p.setDouble('sfxVol', v);
    notifyListeners();
  }
}
