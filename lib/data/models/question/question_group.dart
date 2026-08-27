import 'question.dart';

class QuestionGroup {
  final String title;
  final List<Question> questions;

  QuestionGroup({required this.title, required this.questions});

  QuestionGroup updateQuestions(List<Question> questions) {
    return QuestionGroup(title: title, questions: questions);
  }
}
