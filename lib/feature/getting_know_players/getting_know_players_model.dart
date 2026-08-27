import 'package:auto_route/auto_route.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';
import 'package:quiz/router/app_route.gr.dart';
import 'package:rxdart/subjects.dart';

import 'components/player_state_controller.dart';

class GettingKnowPlayersModel {
  final QuizManager quizManager;
  final StackRouter router;

  GettingKnowPlayersModel({required this.quizManager, required this.router});

  final BehaviorSubject<List<PlayerStateController>> playerStateControllers = BehaviorSubject();

  final BehaviorSubject<bool> startQuiz = BehaviorSubject.seeded(false);

  void init() {
    _initStates();
  }

  void dispose() {
    startQuiz.close();
    playerStateControllers.close();
  }

  Future<void> _initStates() async {
    try {
      final allPlayers = quizManager.allPlayers.valueOrNull ?? [];

      final controllers = List.generate(allPlayers.length, (index) {
        final player = allPlayers[index];

        return PlayerStateController(
          startCallback: () async => await _openDetailPayer(index),
          endCallback: () async => await _nextPlayerStart(index),
          player: player,
        );
      });
      playerStateControllers.add(controllers);

      await Future.delayed(Duration(seconds: 1));
      await _nextPlayerStart(-1);
    } catch (_) {}
  }

  Future<void> _openDetailPayer(int index) async {
    try {
      final controller = playerStateControllers.value[index];
      await router.push(PlayerDetailRoute(playerStateController: controller));
    } catch (_) {
      rethrow;
    }
  }

  Future<void> _nextPlayerStart(int index) async {
    try {
      await Future.delayed(Duration(seconds: 2));
      final controllers = playerStateControllers.valueOrNull ?? [];
      final nextIndex = index + 1;

      if (controllers.length == nextIndex) {
        startQuiz.add(true);
        return;
      }

      final nextPlayer = controllers[nextIndex];
      await nextPlayer.start();
    } catch (_) {}
  }

  void start() {
    router.popAndPush(QuizRoute());
  }
}
