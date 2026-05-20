import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import '../../shared/widgets/cosmic_bg.dart';
import '../../shared/widgets/star_particle.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 3200), () {
      if (mounted) context.go('/getstarted');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CosmicBg(
        imagePath: 'assets/images/bg_splash.png',
        overlayOpacity: 0.25,
        child: Stack(
          children: [
            const StarParticlesOverlay(count: 40),
            SafeArea(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Prism idle Lottie animation
                    SizedBox(
                      height: 180,
                      child: Lottie.asset(
                        'assets/lottie/prism_idle.json',
                        repeat: true,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // App title
                    Text(
                      'NebulynN',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontSize: 42,
                            shadows: [
                              const Shadow(
                                color: Color(0xFF87CEEB),
                                blurRadius: 24,
                              ),
                            ],
                          ),
                    )
                        .animate()
                        .fade(duration: 900.ms)
                        .slideY(begin: 0.3, end: 0, duration: 900.ms, curve: Curves.easeOut),

                    const SizedBox(height: 10),

                    Text(
                      'Cosmic Catch Arcade',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: const Color(0xFFB39DDB),
                            letterSpacing: 2,
                          ),
                    )
                        .animate(delay: 400.ms)
                        .fade(duration: 700.ms)
                        .slideY(begin: 0.2, end: 0, duration: 700.ms),

                    const SizedBox(height: 60),

                    // Loading dots
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (i) {
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 5),
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: Color(0xFFADD8E6),
                            shape: BoxShape.circle,
                          ),
                        )
                            .animate(
                              delay: Duration(milliseconds: 600 + i * 200),
                              onPlay: (c) => c.repeat(reverse: true),
                            )
                            .scaleXY(begin: 0.5, end: 1.2, duration: 600.ms)
                            .fade(begin: 0.3, end: 1.0, duration: 600.ms);
                      }),
                    ),

                    const SizedBox(height: 80),

                    Text(
                      'Orom Vtin',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.white38,
                            letterSpacing: 3,
                            fontSize: 11,
                          ),
                    ).animate(delay: 800.ms).fade(duration: 600.ms),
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
