import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class GameHud extends StatelessWidget {
  final int score;
  final int combo;
  final VoidCallback onPause;

  const GameHud({
    super.key,
    required this.score,
    required this.combo,
    required this.onPause,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Score
            _HudCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'SCORE',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 10,
                      letterSpacing: 1.5,
                      fontFamily: 'Nunito',
                    ),
                  ),
                  Text(
                    '$score',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      fontFamily: 'Orbitron',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 10),

            // Combo
            if (combo > 0)
              _HudCard(
                color: const Color(0x44FFB3C6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('🔥', style: TextStyle(fontSize: 14)),
                    const SizedBox(width: 4),
                    Text(
                      'x$combo',
                      style: const TextStyle(
                        color: Color(0xFFFFB3C6),
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        fontFamily: 'Orbitron',
                      ),
                    ),
                  ],
                ),
              ).animate(key: ValueKey(combo)).scaleXY(begin: 1.3, end: 1.0, duration: 200.ms),

            const Spacer(),

            // Pause button
            GestureDetector(
              onTap: onPause,
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white12,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white24),
                ),
                child: const Icon(Icons.pause_rounded, color: Colors.white, size: 22),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HudCard extends StatelessWidget {
  final Widget child;
  final Color? color;

  const _HudCard({required this.child, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color ?? Colors.white12,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white24),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}
