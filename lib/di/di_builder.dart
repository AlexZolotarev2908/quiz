import 'package:get_it/get_it.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';

final getIt = GetIt.instance;

void initManagers() {
  /// Singleton manager
  getIt.registerSingleton(QuizManager());

  /// Factory manager
}
