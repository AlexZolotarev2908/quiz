import 'package:auto_route/auto_route.dart';
import 'package:quiz/data/models/question/question.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';
import 'package:quiz/router/app_route.gr.dart';

class QuizModel {
  final QuizManager quizManager;
  final StackRouter router;

  QuizModel({required this.quizManager, required this.router});

  Future<void> openQuestion(Question question) async {
    try {
      final activePlayer = quizManager.activePlayer.valueOrNull;
      if (activePlayer == null) {
        selectPlayer();
        return;
      }

      switch (question) {
        case TextAnswerQuestion():
          await router.push(TextAnswerRoute(question: question));
        case MultipleChoiceQuestion():
          await router.push(MultipleChoiceQuestionRoute(question: question));
        case PhotoQuestion():
          await router.push(PhotoQuestionRoute(question: question));
        case VideoQuestion():
          await router.push(VideoQuestionRoute(question: question));
        case AudioQuestion():
          await router.push(AudioQuestionRoute(question: question));
      }
    } catch (_) {}
  }

  Future<void> selectPlayer() async {
    try {
      await router.push(SelectPlayerRoute());
    } catch (_) {}
  }

  Future<void> results() async {
    try {
      await router.push(ResultsRoute());
    } catch (_) {}
  }

  void init() {}

  void dispose() {}
}
