import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import '../../shared/widgets/cosmic_bg.dart';
import '../../shared/widgets/star_particle.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CosmicBg(
        imagePath: 'assets/images/bg_about.png',
        overlayOpacity: 0.30,
        child: Stack(
          children: [
            const StarParticlesOverlay(count: 25),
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
                          'ABOUT',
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

                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 28),
                      child: Column(
                        children: [
                          // Prism idle lottie
                          SizedBox(
                            height: 150,
                            child: Lottie.asset(
                              'assets/lottie/prism_idle.json',
                              repeat: true,
                            ),
                          ).animate().fade(duration: 700.ms).scaleXY(begin: 0.8, end: 1.0),

                          const SizedBox(height: 16),

                          Text(
                            'NebulynN',
                            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                                  fontSize: 36,
                                  shadows: [
                                    const Shadow(
                                        color: Color(0xFFB39DDB), blurRadius: 20),
                                  ],
                                ),
                          ).animate(delay: 200.ms).fade(duration: 600.ms),

                          const SizedBox(height: 6),

                          Text(
                            'Cosmic Catch Arcade',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: const Color(0xFFADD8E6),
                                  letterSpacing: 1.5,
                                ),
                          ).animate(delay: 300.ms).fade(duration: 500.ms),

                          const SizedBox(height: 28),

                          _AboutCard(
                            icon: Icons.games_rounded,
                            title: 'About the Game',
                            content:
                                'NebulynN is a relaxing cosmic catching arcade game. '
                                'Drift your catcher across the screen to collect glowing star crystals '
                                'falling from the cosmos. Dodge dangerous meteors that end your run. '
                                'Build combos to multiply your score and climb the leaderboard!',
                          ).animate(delay: 350.ms).fade(duration: 500.ms).slideY(begin: 0.1, end: 0),

                          const SizedBox(height: 14),

                          _AboutCard(
                            icon: Icons.star_rounded,
                            title: 'How to Play',
                            content:
                                '• Drag left and right to move your catcher\n'
                                '• Catch glowing star crystals for points\n'
                                '• Avoid red meteors — one hit ends the game\n'
                                '• Build combos for bonus score multipliers\n'
                                '• Unlock achievements as you progress',
                          ).animate(delay: 450.ms).fade(duration: 500.ms).slideY(begin: 0.1, end: 0),

                          const SizedBox(height: 14),

                          _AboutCard(
                            icon: Icons.person_rounded,
                            title: 'Developer',
                            content: 'Orom Vtin\ngabeovtin@gmail.com',
                          ).animate(delay: 550.ms).fade(duration: 500.ms).slideY(begin: 0.1, end: 0),

                          const SizedBox(height: 14),

                          GestureDetector(
                            onTap: () => context.push('/privacy'),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.07),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: Colors.white12),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.privacy_tip_rounded,
                                      color: Color(0xFFADD8E6)),
                                  const SizedBox(width: 12),
                                  const Text(
                                    'Privacy Policy',
                                    style: TextStyle(
                                      color: Color(0xFFADD8E6),
                                      fontFamily: 'Nunito',
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const Spacer(),
                                  const Icon(Icons.chevron_right_rounded,
                                      color: Colors.white38),
                                ],
                              ),
                            ),
                          ).animate(delay: 600.ms).fade(duration: 500.ms),

                          const SizedBox(height: 32),

                          Text(
                            '© 2026 Orom Vtin\nAll rights reserved.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white24,
                              fontSize: 11,
                              fontFamily: 'Nunito',
                              height: 1.6,
                            ),
                          ).animate(delay: 700.ms).fade(duration: 400.ms),

                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AboutCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;

  const _AboutCard({
    required this.icon,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFFB39DDB), size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFFB39DDB),
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: const TextStyle(
              color: Colors.white70,
              fontFamily: 'Nunito',
              fontSize: 13,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
