import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class StarParticlesOverlay extends StatelessWidget {
  final int count;
  const StarParticlesOverlay({super.key, this.count = 30});

  @override
  Widget build(BuildContext context) {
    final rng = Random(42);
    return IgnorePointer(
      child: Stack(
        children: List.generate(count, (i) {
          final x = rng.nextDouble();
          final y = rng.nextDouble();
          final size = rng.nextDouble() * 3 + 1.5;
          final delay = rng.nextInt(3000);
          return Positioned(
            left: MediaQuery.of(context).size.width * x,
            top: MediaQuery.of(context).size.height * y,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.8),
                    blurRadius: size * 2,
                  ),
                ],
              ),
            )
                .animate(delay: delay.ms, onPlay: (c) => c.repeat(reverse: true))
                .fade(begin: 0.2, end: 1.0, duration: 1500.ms)
                .scaleXY(begin: 0.8, end: 1.2, duration: 1500.ms),
          );
        }),
      ),
    );
  }
}
