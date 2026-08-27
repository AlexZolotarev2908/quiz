import 'dart:async';
import 'dart:math';

import 'package:auto_route/auto_route.dart';
import 'package:collection/collection.dart';
import 'package:quiz/data/models/players/player.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';
import 'package:rxdart/rxdart.dart';

class SelectPlayerModel {
  final QuizManager quizManager;
  final StackRouter router;

  SelectPlayerModel({required this.quizManager, required this.router});

  final BehaviorSubject<Player?> currentPlayer = BehaviorSubject();

  Timer? _selectPlayerTimer;

  void init() {}

  void start() {
    final players = List<Player>.from(quizManager.allPlayers.valueOrNull ?? []);
    final minQuestion = players.map((p) => p.totalAnswers).min;

    final allPlayers = players.where((p) => p.totalAnswers == minQuestion);

    // final duration = 1;
    final duration = min(allPlayers.length * 2, 8);
    currentPlayer.add(allPlayers.shuffled().firstOrNull);

    _selectPlayerTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      final activePlayer = currentPlayer.value;
      final newPlayers = allPlayers.where((player) => player != activePlayer);
      if (newPlayers.isEmpty) {
        _closeTimer();
        return;
      }

      currentPlayer.add(newPlayers.shuffled().firstOrNull);
      if (timer.tick > duration) {
        _closeTimer();
      }
    });
  }

  void _closeTimer() {
    _selectPlayerTimer?.cancel();
    Future.delayed(Duration(seconds: 2), () {
      quizManager.selectedPlayer(currentPlayer.valueOrNull);
      router.pop();
    });
  }

  void dispose() {
    _selectPlayerTimer?.cancel();
    currentPlayer.close();
  }
}
