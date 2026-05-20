import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import '../../shared/widgets/cosmic_bg.dart';
import '../../shared/widgets/glowing_button.dart';
import '../../shared/widgets/star_particle.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CosmicBg(
        imagePath: 'assets/images/bg_getstarted.png',
        overlayOpacity: 0.30,
        child: Stack(
          children: [
            const StarParticlesOverlay(count: 25),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(flex: 2),

                    // Prism idle lottie
                    SizedBox(
                      height: 160,
                      child: Lottie.asset(
                        'assets/lottie/prism_idle.json',
                        repeat: true,
                        fit: BoxFit.contain,
                      ),
                    ).animate().fade(duration: 700.ms).scaleXY(begin: 0.7, end: 1.0, duration: 700.ms),

                    const SizedBox(height: 28),

                    Text(
                      'Welcome to',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: const Color(0xFFADD8E6),
                            letterSpacing: 2,
                          ),
                    ).animate(delay: 200.ms).fade(duration: 600.ms),

                    const SizedBox(height: 6),

                    Text(
                      'NebulynN',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontSize: 46,
                            shadows: [
                              const Shadow(color: Color(0xFFB39DDB), blurRadius: 28),
                            ],
                          ),
                    ).animate(delay: 300.ms).fade(duration: 700.ms).slideY(begin: 0.2, end: 0),

                    const SizedBox(height: 16),

                    Text(
                      'Drift through the cosmos.\nCatch glowing star crystals.\nDodge the meteors.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.white70,
                            height: 1.7,
                          ),
                    ).animate(delay: 450.ms).fade(duration: 700.ms),

                    const Spacer(flex: 2),

                    GlowingButton(
                      label: 'Begin Journey',
                      icon: Icons.rocket_launch_rounded,
                      onTap: () => context.go('/menu'),
                      width: 240,
                    ).animate(delay: 650.ms).fade(duration: 600.ms).slideY(begin: 0.3, end: 0),

                    const SizedBox(height: 24),

                    TextButton(
                      onPressed: () => context.push('/privacy'),
                      child: Text(
                        'Privacy Policy',
                        style: TextStyle(
                          color: Colors.white38,
                          fontSize: 12,
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.white24,
                        ),
                      ),
                    ).animate(delay: 800.ms).fade(duration: 500.ms),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
