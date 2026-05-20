import 'dart:math';
import 'package:flame/camera.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'components/player_catcher.dart';
import 'components/star_crystal.dart';
import 'components/meteor.dart';

enum GameState { playing, paused, over }

class NebulynnGame extends FlameGame
    with HasCollisionDetection, TapCallbacks, PanDetector {
  final VoidCallback onGameOver;
  final Function(int) onScoreUpdate;
  final Function(int) onComboUpdate;

  NebulynnGame({
    required this.onGameOver,
    required this.onScoreUpdate,
    required this.onComboUpdate,
  });

  late PlayerCatcher player;
  GameState gameState = GameState.playing;

  int _score = 0;
  int _combo = 0;
  int _totalStars = 0;
  double _spawnTimer = 0;
  double _meteorTimer = 0;
  double _spawnInterval = 1.2;
  double _meteorInterval = 3.0;
  double _gameSpeed = 1.0;
  double _difficultyTimer = 0;
  final Random _rng = Random();

  int get score => _score;
  int get combo => _combo;

  @override
  Color backgroundColor() => Colors.transparent;

  @override
  Future<void> onLoad() async {
    camera.viewfinder.anchor = Anchor.topLeft;

    player = PlayerCatcher(
      position: Vector2(size.x / 2, size.y - 100),
      gameSize: size,
    );
    add(player);
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (gameState != GameState.playing) return;

    _difficultyTimer += dt;
    _spawnTimer += dt;
    _meteorTimer += dt;

    // Gradually increase difficulty every 15s
    if (_difficultyTimer >= 15) {
      _difficultyTimer = 0;
      _gameSpeed = (_gameSpeed + 0.15).clamp(1.0, 2.8);
      _spawnInterval = (_spawnInterval - 0.08).clamp(0.4, 1.2);
      _meteorInterval = (_meteorInterval - 0.2).clamp(1.0, 3.0);
    }

    if (_spawnTimer >= _spawnInterval) {
      _spawnTimer = 0;
      _spawnStar();
    }

    if (_meteorTimer >= _meteorInterval) {
      _meteorTimer = 0;
      _spawnMeteor();
    }
  }

  void _spawnStar() {
    final x = _rng.nextDouble() * (size.x - 40) + 20;
    final crystal = StarCrystal(
      position: Vector2(x, -30),
      speed: (120 + _rng.nextDouble() * 60) * _gameSpeed,
      onCaught: _onStarCaught,
      gameSize: size,
    );
    add(crystal);
  }

  void _spawnMeteor() {
    final count = _gameSpeed > 2.0 ? 3 : _gameSpeed > 1.5 ? 2 : 1;
    for (int i = 0; i < count; i++) {
      final x = _rng.nextDouble() * (size.x - 40) + 20;
      final meteor = Meteor(
        position: Vector2(x, -50),
        speed: (180 + _rng.nextDouble() * 80) * _gameSpeed,
        onHit: _onMeteorHit,
        gameSize: size,
      );
      add(meteor);
    }
  }

  void _onStarCaught() {
    _combo++;
    _totalStars++;
    final bonus = _combo >= 10 ? 30 : _combo >= 5 ? 20 : 10;
    _score += bonus;
    onScoreUpdate(_score);
    onComboUpdate(_combo);
  }

  void _onMeteorHit() {
    _combo = 0;
    onComboUpdate(0);
    gameState = GameState.over;
    onGameOver();
  }

  void onPanUpdate(DragUpdateInfo info) {
    if (gameState != GameState.playing) return;
    final newX = (player.position.x + info.delta.global.x)
        .clamp(player.size.x / 2, size.x - player.size.x / 2);
    player.position.x = newX;
  }

  void pauseGame() {
    gameState = GameState.paused;
    pauseEngine();
  }

  void resumeGame() {
    gameState = GameState.playing;
    resumeEngine();
  }

  int get totalStars => _totalStars;
}
