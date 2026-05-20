import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameProvider extends ChangeNotifier {
  int _score        = 0;
  int _highScore    = 0;
  int _combo        = 0;
  int _totalStars   = 0;
  bool _gameRunning = false;
  bool _paused      = false;

  int  get score        => _score;
  int  get highScore    => _highScore;
  int  get combo        => _combo;
  int  get totalStars   => _totalStars;
  bool get gameRunning  => _gameRunning;
  bool get paused       => _paused;

  Future<void> loadHighScore() async {
    final p = await SharedPreferences.getInstance();
    _highScore = p.getInt('highScore') ?? 0;
    notifyListeners();
  }

  void startGame() {
    _score = 0;
    _combo = 0;
    _gameRunning = true;
    _paused = false;
    notifyListeners();
  }

  void addScore(int points) {
    _combo++;
    final bonus = _combo >= 10 ? points * 3 : _combo >= 5 ? points * 2 : points;
    _score += bonus;
    _totalStars++;
    notifyListeners();
  }

  void resetCombo() {
    _combo = 0;
    notifyListeners();
  }

  Future<void> endGame() async {
    _gameRunning = false;
    if (_score > _highScore) {
      _highScore = _score;
      final p = await SharedPreferences.getInstance();
      await p.setInt('highScore', _highScore);
    }
    notifyListeners();
  }

  void pauseGame()  { _paused = true;  notifyListeners(); }
  void resumeGame() { _paused = false; notifyListeners(); }
}
