import 'package:quiz/data/models/question/question.dart';

class Player {
  final String name;
  final String avatar;
  final List<Question> _correctAnswers = [];
  final List<Question> _incorrectAnswers = [];

  Player({required this.name, required this.avatar});

  List<Question> get correctAnswers => List.unmodifiable(_correctAnswers);

  List<Question> get incorrectAnswers => List.unmodifiable(_incorrectAnswers);

  int get playerPoints {
    final positivePoints = _correctAnswers.fold(0, (current, answer) => current + answer.points);
    final negativePoints = _incorrectAnswers.fold(0, (current, answer) => current + answer.points);
    return positivePoints - negativePoints;
  }

  void _addCorrectAnswer(Question question) {
    if (!_hasAnsweredQuestion(question)) {
      _correctAnswers.add(question);
    }
  }

  void _addIncorrectAnswer(Question question) {
    if (!_hasAnsweredQuestion(question)) {
      _incorrectAnswers.add(question);
    }
  }

  void addAnswer(Question question, {required bool isCorrect}) {
    if (isCorrect) {
      _addCorrectAnswer(question);
    } else {
      _addIncorrectAnswer(question);
    }
  }

  bool _hasAnsweredQuestion(Question question) {
    return [..._correctAnswers, ..._incorrectAnswers].any((q) => q.id == question.id);
  }

  int get totalAnswers => _correctAnswers.length + _incorrectAnswers.length;

  double get accuracy {
    if (totalAnswers == 0) return 0.0;
    return (_correctAnswers.length / totalAnswers) * 100;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Player && runtimeType == other.runtimeType && name == other.name && avatar == other.avatar;
  }

  @override
  int get hashCode => Object.hash(name, avatar);
}
