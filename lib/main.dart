import 'package:flutter/material.dart';
import 'package:quiz/di/di_builder.dart';

import 'router/app_route.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  initManagers();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'QUIZ',
      debugShowCheckedModeBanner: false,
      routerConfig: _appRouter.config(),
      theme: buildAppTheme(),
    );
  }
}
