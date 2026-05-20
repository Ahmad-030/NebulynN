import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../shared/widgets/glowing_button.dart';

class PauseOverlay extends StatelessWidget {
  final VoidCallback onResume;
  final VoidCallback onQuit;

  const PauseOverlay({
    super.key,
    required this.onResume,
    required this.onQuit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xAA0D0825),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '⏸ PAUSED',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: const Color(0xFFADD8E6),
                    shadows: [
                      const Shadow(color: Color(0xFF87CEEB), blurRadius: 20),
                    ],
                  ),
            ).animate().fade(duration: 300.ms).slideY(begin: -0.2, end: 0),

            const SizedBox(height: 40),

            GlowingButton(
              label: 'Resume',
              icon: Icons.play_arrow_rounded,
              onTap: onResume,
              color: const Color(0xFFB39DDB),
            ).animate(delay: 100.ms).fade(duration: 300.ms),

            const SizedBox(height: 16),

            GlowingButton(
              label: 'Quit to Menu',
              icon: Icons.home_rounded,
              onTap: onQuit,
              color: const Color(0xFF87CEEB),
            ).animate(delay: 180.ms).fade(duration: 300.ms),
          ],
        ),
      ),
    );
  }
}
