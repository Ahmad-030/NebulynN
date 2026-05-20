import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Achievement {
  final String id;
  final String title;
  final String description;
  final String icon;
  bool unlocked;

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    this.unlocked = false,
  });
}

class AchievementsProvider extends ChangeNotifier {
  final List<Achievement> _achievements = [
    Achievement(
      id: 'stars_500',
      title: 'Star Collector',
      description: 'Catch 500 stars',
      icon: '⭐',
    ),
    Achievement(
      id: 'meteor_storm',
      title: 'Storm Survivor',
      description: 'Survive a meteor storm',
      icon: '☄️',
    ),
    Achievement(
      id: 'combo_100',
      title: 'Combo Master',
      description: 'Reach a 100 combo',
      icon: '🔥',
    ),
    Achievement(
      id: 'score_1000',
      title: 'Cosmic Scorer',
      description: 'Reach score 1,000',
      icon: '🌟',
    ),
    Achievement(
      id: 'score_5000',
      title: 'Nebula Legend',
      description: 'Reach score 5,000',
      icon: '💫',
    ),
    Achievement(
      id: 'first_game',
      title: 'First Launch',
      description: 'Play your first game',
      icon: '🚀',
    ),
  ];

  List<Achievement> get achievements => _achievements;
  int get unlockedCount => _achievements.where((a) => a.unlocked).length;

  Future<void> init() async {
    final p = await SharedPreferences.getInstance();
    for (final a in _achievements) {
      a.unlocked = p.getBool('ach_${a.id}') ?? false;
    }
    notifyListeners();
  }

  Future<void> unlock(String id) async {
    final ach = _achievements.firstWhere((a) => a.id == id, orElse: () => throw Exception());
    if (ach.unlocked) return;
    ach.unlocked = true;
    final p = await SharedPreferences.getInstance();
    await p.setBool('ach_$id', true);
    notifyListeners();
  }

  Future<void> checkAchievements({
    required int totalStars,
    required int combo,
    required int score,
    bool meteorStorm = false,
  }) async {
    if (totalStars >= 500)  await unlock('stars_500');
    if (combo >= 100)       await unlock('combo_100');
    if (score >= 1000)      await unlock('score_1000');
    if (score >= 5000)      await unlock('score_5000');
    if (meteorStorm)        await unlock('meteor_storm');
    await unlock('first_game');
  }
}
