import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/audio/audio_service.dart';
import '../../shared/providers/achievements_provider.dart';
import '../../shared/widgets/cosmic_bg.dart';
import 'nebulynn_game.dart';
import 'game_hud.dart';
import '../pause/pause_overlay.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late NebulynnGame _game;
  int _score = 0;
  int _combo = 0;
  bool _paused = false;

  @override
  void initState() {
    super.initState();
    _game = NebulynnGame(
      onGameOver: _handleGameOver,
      onScoreUpdate: (s) => setState(() => _score = s),
      onComboUpdate: (c) => setState(() => _combo = c),
    );
    context.read<AudioService>().resumeMusic();
  }

  Future<void> _handleGameOver() async {
    final audio = context.read<AudioService>();
    audio.playLose();

    final achievements = context.read<AchievementsProvider>();
    await achievements.checkAchievements(
      totalStars: _game.totalStars,
      combo: _combo,
      score: _score,
    );

    if (mounted) {
      context.pushReplacement('/gameover?score=$_score');
    }
  }

  void _togglePause() {
    setState(() => _paused = !_paused);
    if (_paused) {
      _game.pauseGame();
      context.read<AudioService>().pauseMusic();
    } else {
      _game.resumeGame();
      context.read<AudioService>().resumeMusic();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Game background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/bg_game.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: const Color(0xFF0D0825)),
            ),
          ),

          // Flame game
          Positioned.fill(
            child: GameWidget(game: _game),
          ),

          // HUD
          Positioned.fill(
            child: GameHud(
              score: _score,
              combo: _combo,
              onPause: _togglePause,
            ),
          ),

          // Pause overlay
          if (_paused)
            PauseOverlay(
              onResume: _togglePause,
              onQuit: () => context.go('/menu'),
            ).animate().fade(duration: 250.ms),
        ],
      ),
    );
  }
}
