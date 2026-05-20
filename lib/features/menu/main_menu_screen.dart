import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import '../../core/audio/audio_service.dart';
import '../../shared/providers/game_provider.dart';
import '../../shared/widgets/cosmic_bg.dart';
import '../../shared/widgets/glowing_button.dart';
import '../../shared/widgets/star_particle.dart';

class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({super.key});

  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GameProvider>().loadHighScore();
    context.read<AudioService>().resumeMusic();
  }

  @override
  Widget build(BuildContext context) {
    final highScore = context.watch<GameProvider>().highScore;

    return Scaffold(
      body: CosmicBg(
        imagePath: 'assets/images/bg_menu.png',
        overlayOpacity: 0.28,
        child: Stack(
          children: [
            const StarParticlesOverlay(count: 30),
            SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // Settings icon top-right
                  Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: IconButton(
                        onPressed: () => context.push('/settings'),
                        icon: const Icon(Icons.settings_rounded, color: Colors.white70, size: 28),
                      ),
                    ),
                  ).animate(delay: 300.ms).fade(duration: 500.ms),

                  const SizedBox(height: 8),

                  // Prism idle lottie
                  SizedBox(
                    height: 130,
                    child: Lottie.asset(
                      'assets/lottie/prism_idle.json',
                      repeat: true,
                      fit: BoxFit.contain,
                    ),
                  ).animate().fade(duration: 700.ms).scaleXY(begin: 0.8, end: 1.0),

                  const SizedBox(height: 12),

                  Text(
                    'NebulynN',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          fontSize: 40,
                          shadows: [
                            const Shadow(color: Color(0xFF87CEEB), blurRadius: 22),
                          ],
                        ),
                  ).animate(delay: 200.ms).fade(duration: 700.ms).slideY(begin: -0.2, end: 0),

                  const SizedBox(height: 4),

                  Text(
                    'Cosmic Catch Arcade',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFFB39DDB),
                          letterSpacing: 2,
                        ),
                  ).animate(delay: 350.ms).fade(duration: 600.ms),

                  const SizedBox(height: 10),

                  // High score badge
                  if (highScore > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFFFD700).withOpacity(0.4)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('⭐', style: TextStyle(fontSize: 14)),
                          const SizedBox(width: 6),
                          Text(
                            'Best: $highScore',
                            style: const TextStyle(
                              color: Color(0xFFFFD700),
                              fontFamily: 'Nunito',
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ).animate(delay: 500.ms).fade(duration: 500.ms),

                  const Spacer(),

                  // Menu buttons
                  ..._menuItems(context).asMap().entries.map((entry) {
                    final i = entry.key;
                    final item = entry.value;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: item
                          .animate(delay: Duration(milliseconds: 400 + i * 100))
                          .fade(duration: 500.ms)
                          .slideX(begin: -0.15, end: 0, duration: 500.ms),
                    );
                  }),

                  const Spacer(),

                  // Developer tag
                  Text(
                    'Orom Vtin',
                    style: TextStyle(
                      color: Colors.white24,
                      fontSize: 10,
                      letterSpacing: 2.5,
                      fontFamily: 'Nunito',
                    ),
                  ).animate(delay: 900.ms).fade(duration: 500.ms),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _menuItems(BuildContext context) => [
        GlowingButton(
          label: 'Play Now',
          icon: Icons.play_arrow_rounded,
          onTap: () {
            context.read<AudioService>().playSwap();
            context.push('/game');
          },
          color: const Color(0xFFB39DDB),
        ),
        GlowingButton(
          label: 'High Scores',
          icon: Icons.leaderboard_rounded,
          onTap: () => context.push('/highscore'),
          color: const Color(0xFF87CEEB),
        ),
        GlowingButton(
          label: 'Achievements',
          icon: Icons.emoji_events_rounded,
          onTap: () => context.push('/achievements'),
          color: const Color(0xFFFFB3C6),
        ),
        GlowingButton(
          label: 'Settings',
          icon: Icons.tune_rounded,
          onTap: () => context.push('/settings'),
          color: const Color(0xFFADD8E6),
        ),
        GlowingButton(
          label: 'About',
          icon: Icons.info_outline_rounded,
          onTap: () => context.push('/about'),
          color: const Color(0xFFB39DDB).withBlue(200),
        ),
      ];
}
