import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/di/di_builder.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';

import 'select_player_model.dart';
import 'select_player_view.dart';

@RoutePage()
class SelectPlayerScreen extends StatelessWidget {
  const SelectPlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (context) {
        return SelectPlayerModel(quizManager: getIt<QuizManager>(), router: context.router)..init();
      },
      dispose: (_, model) => model.dispose(),
      child: SelectPlayerView(),
    );
  }
}
