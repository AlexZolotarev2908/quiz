import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/di/di_builder.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';
import 'package:quiz/feature/getting_know_players/components/player_state_controller.dart';

import 'player_detail_model.dart';
import 'player_detail_view.dart';

@RoutePage()
class PlayerDetailScreen extends StatefulWidget {
  const PlayerDetailScreen({super.key, required this.playerStateController});

  final PlayerStateController playerStateController;

  @override
  State<PlayerDetailScreen> createState() => _PlayerDetailScreenState();
}

class _PlayerDetailScreenState extends State<PlayerDetailScreen> with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (context) {
        return PlayerDetailModel(
          quizManager: getIt<QuizManager>(),
          playerStateController: widget.playerStateController,
          router: context.router,
          tickerProvider: this,
        )..init();
      },
      dispose: (_, model) => model.dispose(),
      child: PlayerDetailView(),
    );
  }
}
