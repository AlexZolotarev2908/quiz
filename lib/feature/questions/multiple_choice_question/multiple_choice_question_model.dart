import 'package:auto_route/auto_route.dart';
import 'package:quiz/data/models/question/question.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';
import 'package:rxdart/rxdart.dart';

class MultipleChoiceQuestionModel {
  final QuizManager quizManager;
  final StackRouter router;
  final MultipleChoiceQuestion question;

  MultipleChoiceQuestionModel({required this.quizManager, required this.router, required this.question});

  final BehaviorSubject<QuestionOption?> selectedOption = BehaviorSubject();

  void init() {}

  void dispose() {
    selectedOption.close();
  }

  Future<void> setAnswer(QuestionOption option) async {
    selectedOption.add(option);

    Future.delayed(Duration(seconds: 4), () {
      quizManager.addAnswer(question: question, isCorrect: option.valid);
      router.pop();
    });
  }
}
