import 'package:auto_route/auto_route.dart';
import 'package:quiz/data/models/question/question.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';

class VideoQuestionModel {
  final QuizManager quizManager;
  final StackRouter router;
  final VideoQuestion question;

  VideoQuestionModel({required this.quizManager, required this.router, required this.question});

  void init() {}

  void dispose() {}
}
