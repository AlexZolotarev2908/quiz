import 'dart:async';

import 'package:quiz/data/models/players/player.dart';
import 'package:rxdart/rxdart.dart';

typedef FutureCallback = Future<void> Function();

class PlayerStateController {
  final FutureCallback startCallback;
  final FutureCallback endCallback;
  final Player player;

  Duration animationDuration = Duration(seconds: 2);
  double blurValue = 200;

  BehaviorSubject<bool> get enable => _enable;

  final BehaviorSubject<bool> _enable = BehaviorSubject.seeded(false);
  final BehaviorSubject<bool> textVisible = BehaviorSubject.seeded(false);

  PlayerStateController({required this.startCallback, required this.endCallback, required this.player});

  Future<void> start() async {
    try {
      await startCallback.call();
      _enable.add(true);
      await Future.delayed(Duration(seconds: 1), () => textVisible.add(true));
      await endCallback.call();
    } catch (_) {
      rethrow;
    }
  }

  void dispose() {
    _enable.close();
    textVisible.close();
  }
}
