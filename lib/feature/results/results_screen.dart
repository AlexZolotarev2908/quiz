import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/di/di_builder.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';

import 'results_model.dart';
import 'results_view.dart';

@RoutePage()
class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (context) {
        return ResultsModel(quizManager: getIt<QuizManager>(), router: context.router)..init();
      },
      dispose: (_, model) => model.dispose(),
      child: ResultsView(),
    );
  }
}
