import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/di/di_builder.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';
import 'package:quiz/feature/quiz/quiz_model.dart';
import 'package:quiz/feature/quiz/quiz_view.dart';

import 'welcome_model.dart';
import 'welcome_view.dart';

@RoutePage()
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (context) {
        return WelcomeModel(router: context.router)..init();
      },
      dispose: (_, model) => model.dispose(),
      child: WelcomeView(),
    );
  }
}
