import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/audio/audio_service.dart';
import '../../shared/widgets/cosmic_bg.dart';
import '../../shared/widgets/glowing_button.dart';
import '../../shared/widgets/star_particle.dart';

class GameOverScreen extends StatefulWidget {
  final int score;
  const GameOverScreen({super.key, required this.score});

  @override
  State<GameOverScreen> createState() => _GameOverScreenState();
}

class _GameOverScreenState extends State<GameOverScreen> {
  int _highScore = 0;
  bool _isNewRecord = false;

  @override
  void initState() {
    super.initState();
    _loadHighScore();
  }

  Future<void> _loadHighScore() async {
    final p = await SharedPreferences.getInstance();
    final hs = p.getInt('highScore') ?? 0;
    setState(() {
      _highScore = hs;
      _isNewRecord = widget.score > hs;
    });
    if (_isNewRecord) {
      await p.setInt('highScore', widget.score);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CosmicBg(
        imagePath: 'assets/images/bg_splash.png',
        overlayOpacity: 0.45,
        child: Stack(
          children: [
            const StarParticlesOverlay(count: 20),
            SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Game over lottie
                      SizedBox(
                        height: 180,
                        child: Lottie.asset(
                          'assets/lottie/game_over.json',
                          repeat: false,
                          fit: BoxFit.contain,
                        ),
                      ).animate().fade(duration: 600.ms).scaleXY(begin: 0.7, end: 1.0),

                      const SizedBox(height: 16),

                      Text(
                        'GAME OVER',
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              color: const Color(0xFFFF6B6B),
                              shadows: [
                                const Shadow(color: Color(0xFFFF6B6B), blurRadius: 20),
                              ],
                            ),
                      ).animate(delay: 300.ms).fade(duration: 600.ms).slideY(begin: -0.2, end: 0),

                      const SizedBox(height: 30),

                      // Score card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white10,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white24),
                        ),
                        child: Column(
                          children: [
                            if (_isNewRecord) ...[
                              Lottie.asset(
                                'assets/lottie/win_confetti.json',
                                height: 80,
                                repeat: true,
                              ),
                              Text(
                                '🎉 NEW RECORD!',
                                style: TextStyle(
                                  color: const Color(0xFFFFD700),
                                  fontFamily: 'Orbitron',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  shadows: [
                                    Shadow(color: const Color(0xFFFFD700), blurRadius: 16),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 12),
                            ],
                            Text(
                              'Your Score',
                              style: TextStyle(color: Colors.white54, fontFamily: 'Nunito'),
                            ),
                            Text(
                              '${widget.score}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontFamily: 'Orbitron',
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Divider(color: Colors.white24),
                            const SizedBox(height: 8),
                            Text(
                              'Best: ${_isNewRecord ? widget.score : _highScore}',
                              style: const TextStyle(
                                color: Color(0xFFFFD700),
                                fontFamily: 'Nunito',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ).animate(delay: 400.ms).fade(duration: 600.ms).slideY(begin: 0.2, end: 0),

                      const SizedBox(height: 32),

                      GlowingButton(
                        label: 'Play Again',
                        icon: Icons.replay_rounded,
                        onTap: () {
                          context.read<AudioService>().playSwap();
                          context.pushReplacement('/game');
                        },
                        color: const Color(0xFFB39DDB),
                      ).animate(delay: 600.ms).fade(duration: 500.ms),

                      const SizedBox(height: 14),

                      GlowingButton(
                        label: 'Main Menu',
                        icon: Icons.home_rounded,
                        onTap: () => context.go('/menu'),
                        color: const Color(0xFF87CEEB),
                      ).animate(delay: 700.ms).fade(duration: 500.ms),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
