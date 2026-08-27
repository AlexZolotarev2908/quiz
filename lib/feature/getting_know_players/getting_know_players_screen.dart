import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/di/di_builder.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';

import 'getting_know_players_model.dart';
import 'getting_know_players_view.dart';

@RoutePage()
class GettingKnowPlayersScreen extends StatelessWidget {
  const GettingKnowPlayersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (context) {
        return GettingKnowPlayersModel(quizManager: getIt<QuizManager>(), router: context.router)..init();
      },
      dispose: (_, model) => model.dispose(),
      child: GettingKnowPlayersView(),
    );
  }
}
