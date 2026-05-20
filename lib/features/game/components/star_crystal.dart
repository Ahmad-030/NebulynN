import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'player_catcher.dart';

class StarCrystal extends PositionComponent
    with HasGameRef, CollisionCallbacks {
  final double speed;
  final VoidCallback onCaught;
  final Vector2 gameSize;
  bool _caught = false;

  StarCrystal({
    required Vector2 position,
    required this.speed,
    required this.onCaught,
    required this.gameSize,
  }) : super(position: position, size: Vector2(28, 28), anchor: Anchor.center);

  double _pulse = 0;

  @override
  Future<void> onLoad() async {
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.y += speed * dt;
    _pulse += dt * 3;

    if (position.y > gameSize.y + 40) {
      removeFromParent();
    }
  }

  @override
  void onCollisionStart(Set<Vector2> pts, PositionComponent other) {
    super.onCollisionStart(pts, other);
    if (other is PlayerCatcher && !_caught) {
      _caught = true;
      onCaught();
      removeFromParent();
    }
  }

  @override
  void render(Canvas canvas) {
    final glow = 0.6 + 0.4 * (((_pulse) % (2 * 3.14159)).sin() * 0.5 + 0.5);

    final glowPaint = Paint()
      ..color = const Color(0xFFFFD700).withOpacity(glow * 0.5)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    canvas.drawCircle(Offset(size.x / 2, size.y / 2), 14, glowPaint);

    // Draw 6-pointed star
    final starPaint = Paint()
      ..color = const Color(0xFFFFD700)
      ..style = PaintingStyle.fill;

    _drawStar(canvas, starPaint, size.x / 2, size.y / 2, 12, 5, 6);

    // White center
    final centerPaint = Paint()..color = Colors.white.withOpacity(0.85);
    canvas.drawCircle(Offset(size.x / 2, size.y / 2), 4, centerPaint);
  }

  void _drawStar(Canvas canvas, Paint paint, double cx, double cy,
      double outer, double inner, int points) {
    final path = Path();
    final angle = -3.14159 / 2;
    for (int i = 0; i < points * 2; i++) {
      final r = i.isEven ? outer : inner;
      final a = angle + i * 3.14159 / points;
      final x = cx + r * (a).cos();
      final y = cy + r * (a).sin();
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    path.close();
    canvas.drawPath(path, paint);
  }
}

extension on double {
  double sin() => _sin(this);
  double cos() => _cos(this);
}

double _sin(double x) {
  // Simple sine via dart:math
  // ignore: avoid_redundant_argument_values
  return (x - x * x * x / 6 + x * x * x * x * x / 120);
}

double _cos(double x) {
  return (1 - x * x / 2 + x * x * x * x / 24);
}
