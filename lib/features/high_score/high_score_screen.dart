import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../shared/widgets/cosmic_bg.dart';
import '../../shared/widgets/glowing_button.dart';
import '../../shared/widgets/star_particle.dart';

class HighScoreScreen extends StatefulWidget {
  const HighScoreScreen({super.key});

  @override
  State<HighScoreScreen> createState() => _HighScoreScreenState();
}

class _HighScoreScreenState extends State<HighScoreScreen> {
  int _highScore = 0;
  List<int> _scores = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    setState(() {
      _highScore = p.getInt('highScore') ?? 0;
      _scores = (p.getStringList('scoreHistory') ?? [])
          .map(int.parse)
          .toList()
        ..sort((a, b) => b.compareTo(a));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CosmicBg(
        imagePath: 'assets/images/bg_highscore.png',
        overlayOpacity: 0.35,
        child: Stack(
          children: [
            const StarParticlesOverlay(count: 30),
            SafeArea(
              child: Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => context.pop(),
                          icon: const Icon(Icons.arrow_back_ios_new_rounded,
                              color: Colors.white70),
                        ),
                        const Spacer(),
                        Text(
                          'HIGH SCORES',
                          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                fontSize: 18,
                                letterSpacing: 2,
                              ),
                        ),
                        const Spacer(),
                        const SizedBox(width: 48),
                      ],
                    ),
                  ).animate().fade(duration: 500.ms),

                  // Confetti + best score
                  SizedBox(
                    height: 100,
                    child: Lottie.asset(
                      'assets/lottie/win_confetti.json',
                      repeat: true,
                      fit: BoxFit.contain,
                    ),
                  ).animate().fade(duration: 600.ms),

                  Text(
                    '⭐ BEST SCORE ⭐',
                    style: TextStyle(
                      color: const Color(0xFFFFD700),
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      letterSpacing: 2,
                    ),
                  ).animate(delay: 200.ms).fade(duration: 500.ms),

                  const SizedBox(height: 8),

                  Text(
                    '$_highScore',
                    style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'Orbitron',
                      fontSize: 56,
                      fontWeight: FontWeight.bold,
                      shadows: [Shadow(color: Color(0xFFFFD700), blurRadius: 24)],
                    ),
                  ).animate(delay: 300.ms).fade(duration: 600.ms).scaleXY(begin: 0.8, end: 1.0),

                  const SizedBox(height: 24),

                  // Score history
                  if (_scores.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        'Recent Games',
                        style: TextStyle(
                          color: Colors.white54,
                          fontFamily: 'Nunito',
                          fontSize: 13,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: _scores.take(10).length,
                        itemBuilder: (_, i) {
                          final medals = ['🥇', '🥈', '🥉'];
                          final medal = i < 3 ? medals[i] : '${i + 1}.';
                          return Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            decoration: BoxDecoration(
                              color: i == 0 ? Colors.white : Colors.white.withOpacity(0.07),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: i == 0
                                    ? const Color(0xFFFFD700).withOpacity(0.4)
                                    : Colors.white12,
                              ),
                            ),
                            child: Row(
                              children: [
                                Text(medal, style: const TextStyle(fontSize: 18)),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Text(
                                    'Score ${_scores[i]}',
                                    style: TextStyle(
                                      color: i == 0 ? const Color(0xFFFFD700) : Colors.white70,
                                      fontFamily: 'Nunito',
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ).animate(delay: Duration(milliseconds: 100 + i * 60)).fade(duration: 400.ms).slideX(begin: 0.1, end: 0);
                        },
                      ),
                    ),
                  ] else ...[
                    const Spacer(),
                    Text(
                      'No scores yet.\nPlay your first game!',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white38, fontFamily: 'Nunito'),
                    ),
                    const SizedBox(height: 24),
                    GlowingButton(
                      label: 'Play Now',
                      icon: Icons.play_arrow_rounded,
                      onTap: () => context.push('/game'),
                    ),
                    const Spacer(),
                  ],

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
