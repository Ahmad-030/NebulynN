import 'dart:math' as math;
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'player_catcher.dart';

class Meteor extends PositionComponent with HasGameRef, CollisionCallbacks {
  final double speed;
  final VoidCallback onHit;
  final Vector2 gameSize;
  bool _hit = false;
  final double _rotation;

  Meteor({
    required Vector2 position,
    required this.speed,
    required this.onHit,
    required this.gameSize,
  })  : _rotation = math.Random().nextDouble() * 2 * math.pi,
        super(position: position, size: Vector2(34, 34), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    add(CircleHitbox());
  }

  double _angle = 0;

  @override
  void update(double dt) {
    super.update(dt);
    position.y += speed * dt;
    _angle += dt * 1.5;
    angle = _rotation + _angle;
    if (position.y > gameSize.y + 50) removeFromParent();
  }

  @override
  void onCollisionStart(Set<Vector2> pts, PositionComponent other) {
    super.onCollisionStart(pts, other);
    if (other is PlayerCatcher && !_hit) {
      _hit = true;
      onHit();
      removeFromParent();
    }
  }

  @override
  void render(Canvas canvas) {
    final glowPaint = Paint()
      ..color = const Color(0xFFFF6B6B).withOpacity(0.4)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);
    canvas.drawCircle(Offset(size.x / 2, size.y / 2), 16, glowPaint);

    final bodyPaint = Paint()
      ..color = const Color(0xFFFF6B6B)
      ..style = PaintingStyle.fill;

    final corePaint = Paint()
      ..color = const Color(0xFFFFAA88)
      ..style = PaintingStyle.fill;

    final path = Path();
    final cx = size.x / 2;
    final cy = size.y / 2;
    const r = 14.0;
    final pts = 7;
    for (int i = 0; i < pts; i++) {
      final a = 2 * math.pi * i / pts - math.pi / 2;
      final bumpR = r + (i % 2 == 0 ? 3.0 : -2.0);
      final x = cx + bumpR * math.cos(a);
      final y = cy + bumpR * math.sin(a);
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    path.close();

    canvas.drawPath(path, bodyPaint);
    canvas.drawCircle(Offset(cx - 3, cy - 3), 5, corePaint);

    // Crater details
    final craterPaint = Paint()
      ..color = const Color(0xFFCC4444).withOpacity(0.6)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx + 4, cy + 4), 3, craterPaint);
    canvas.drawCircle(Offset(cx - 5, cy + 2), 2, craterPaint);
  }
}
