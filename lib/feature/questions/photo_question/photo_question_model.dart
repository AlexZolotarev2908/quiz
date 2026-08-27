import 'package:auto_route/auto_route.dart';
import 'package:quiz/data/models/question/question.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';
import 'package:rxdart/rxdart.dart';

class PhotoQuestionModel {
  final QuizManager quizManager;
  final StackRouter router;
  final PhotoQuestion question;

  PhotoQuestionModel({required this.quizManager, required this.router, required this.question});

  final BehaviorSubject<QuestionState> questionState = BehaviorSubject.seeded(QuestionState.initial);

  void init() {}

  void checkAnswer() {
    questionState.add(QuestionState.checkingAnswer);
  }

  void positiveAnswer() {
    quizManager.addAnswer(question: question, isCorrect: true);
    router.pop();
  }

  void negativeAnswer() {
    quizManager.addAnswer(question: question, isCorrect: false);
    router.pop();
  }

  void dispose() {
    questionState.close();
  }
}
