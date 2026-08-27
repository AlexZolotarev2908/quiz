import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'app_route.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: WelcomeRoute.page, initial: true),
    AutoRoute(page: GettingKnowPlayersRoute.page),
    CustomRoute(
      opaque: false,
      barrierColor: Colors.black.withOpacity(0.625),
      fullscreenDialog: true,
      page: PlayerDetailRoute.page,
      transitionsBuilder: TransitionsBuilders.fadeIn,
      duration: Duration(milliseconds: 500),
      reverseDuration: Duration(milliseconds: 500),
    ),
    AutoRoute(page: QuizRoute.page),
    // Questions
    AutoRoute(page: AudioQuestionRoute.page),
    AutoRoute(page: PhotoQuestionRoute.page),
    AutoRoute(page: VideoQuestionRoute.page),
    AutoRoute(page: TextAnswerRoute.page),
    AutoRoute(page: MultipleChoiceQuestionRoute.page),
    CustomRoute(page: SelectPlayerRoute.page, customRouteBuilder: dialogBuilder),
    AutoRoute(page: ResultsRoute.page),
  ];
}

Route<T> dialogBuilder<T>(BuildContext context, Widget child, AutoRoutePage<T> page) {
  return DialogRoute(
    barrierDismissible: true,
    context: context,
    builder: (BuildContext context) {
      final width = MediaQuery.of(context).size.width;
      final height = MediaQuery.of(context).size.height;

      return Dialog(
        insetPadding: EdgeInsets.symmetric(vertical: height / 24, horizontal: width / 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: child,
      );
    },
    settings: page,
  );
}
