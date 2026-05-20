import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class PlayerCatcher extends PositionComponent with HasGameRef {
  final Vector2 gameSize;

  PlayerCatcher({required Vector2 position, required this.gameSize})
      : super(
          position: position,
          size: Vector2(90, 22),
          anchor: Anchor.center,
        );

  @override
  Future<void> onLoad() async {
    add(RectangleHitbox());
  }

  @override
  void render(Canvas canvas) {
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFB39DDB), Color(0xFF87CEEB)],
      ).createShader(Rect.fromLTWH(0, 0, size.x, size.y));

    final glowPaint = Paint()
      ..color = const Color(0xFFB39DDB).withOpacity(0.45)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);

    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.x, size.y),
      const Radius.circular(11),
    );

    canvas.drawRRect(rect, glowPaint);
    canvas.drawRRect(rect, paint);

    // Gem in center
    final gemPaint = Paint()..color = const Color(0xFFFFFFFF).withOpacity(0.8);
    canvas.drawCircle(Offset(size.x / 2, size.y / 2), 5, gemPaint);
  }
}
