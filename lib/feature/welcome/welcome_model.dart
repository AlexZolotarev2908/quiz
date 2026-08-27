import 'package:auto_route/auto_route.dart';
import 'package:quiz/router/app_route.gr.dart';

class WelcomeModel {
  final StackRouter router;

  WelcomeModel({required this.router});

  void init() {}

  void dispose() {}

  void start() {
    router.popAndPush(GettingKnowPlayersRoute());
  }
}
