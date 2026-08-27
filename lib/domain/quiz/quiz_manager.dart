import 'package:quiz/data/models/players/player.dart';
import 'package:quiz/data/models/question/question.dart';
import 'package:quiz/data/models/question/question_group.dart';
import 'package:quiz/data/models/question/quiz.dart';
import 'package:quiz/mocks/players.dart';
import 'package:quiz/mocks/questions.dart';
import 'package:rxdart/rxdart.dart';

class QuizManager {
  final BehaviorSubject<List<Player>> allPlayers = BehaviorSubject.seeded(quizPlayersMock..shuffle());
  final BehaviorSubject<Quiz> quizState = BehaviorSubject.seeded(quizMock);
  final BehaviorSubject<Player?> activePlayer = BehaviorSubject();

  void selectedPlayer(Player? player) => activePlayer.add(player);

  void addAnswer({required Question question, required bool isCorrect}) {
    final player = activePlayer.valueOrNull;
    if (player == null) return;

    player.addAnswer(question, isCorrect: isCorrect);

    final players = List<Player>.from(allPlayers.valueOrNull ?? []);
    final playerIndex = players.indexOf(player);
    if (playerIndex < 0) return;

    players[playerIndex] = player;
    allPlayers.add(players);
    activePlayer.add(null);

    final questionGroups = List<QuestionGroup>.from(quizState.valueOrNull?.questionGroups ?? []);
    final groupIndex = questionGroups.indexWhere((group) => group.questions.any((q) => q == question));
    if (groupIndex < 0) return;

    final questions = List<Question>.from(questionGroups[groupIndex].questions);
    final questionIndex = questions.indexOf(question);
    if (questionIndex < 0) return;

    questions[questionIndex] = questions[questionIndex].newState(isCorrect);
    questionGroups[groupIndex] = questionGroups[groupIndex].updateQuestions(questions);
    quizState.add(Quiz(questionGroups: questionGroups));
  }
}
