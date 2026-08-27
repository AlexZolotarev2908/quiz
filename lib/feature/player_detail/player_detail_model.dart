import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';
import 'package:quiz/feature/getting_know_players/components/player_state_controller.dart';
import 'package:rxdart/rxdart.dart';

class PlayerDetailModel {
  final QuizManager quizManager;
  final StackRouter router;
  final PlayerStateController playerStateController;
  final TickerProvider tickerProvider;

  PlayerDetailModel({
    required this.quizManager,
    required this.router,
    required this.playerStateController,
    required this.tickerProvider,
  });

  late AnimationController _controller;
  late Animation<double> photoAnimation;
  late Animation<double> nameAnimation;

  final BehaviorSubject<bool> textVisible = BehaviorSubject.seeded(true);

  void init() {
    _controller = AnimationController(duration: playerStateController.animationDuration, vsync: tickerProvider);

    photoAnimation = Tween<double>(
      begin: playerStateController.blurValue,
      end: 0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    nameAnimation = Tween<double>(
      begin: 0,
      end: playerStateController.player.name.length.toDouble(),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.addStatusListener(_animationListener);
    _startAnimation();
  }

  Future<void> _startAnimation() async {
    try {
      await Future.delayed(Duration(milliseconds: 500), () => _controller.forward());
    } catch (_) {}
  }

  Future<void> _animationListener(AnimationStatus status) async {
    try {
      if (status == AnimationStatus.completed) Future.delayed(const Duration(seconds: 3), router.maybePop);
    } catch (_) {}
  }

  void heroAnimationCallback(HeroFlightDirection direction) {
    if (direction == HeroFlightDirection.pop && textVisible.valueOrNull == true) textVisible.value = false;
  }

  void dispose() {
    _controller.removeStatusListener(_animationListener);
    _controller.dispose();
    textVisible.close();
  }
}
