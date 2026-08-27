import 'package:audioplayers/audioplayers.dart';
import 'package:auto_route/auto_route.dart';
import 'package:quiz/data/models/question/question.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';
import 'package:rxdart/rxdart.dart';

class AudioQuestionModel {
  final QuizManager quizManager;
  final StackRouter router;
  final AudioQuestion question;

  AudioQuestionModel({required this.quizManager, required this.router, required this.question});

  final AudioPlayer _player = AudioPlayer();

  final BehaviorSubject<PlayerState> playerStateSubject = BehaviorSubject<PlayerState>.seeded(PlayerState.stopped);

  final BehaviorSubject<Duration> positionSubject = BehaviorSubject<Duration>.seeded(Duration.zero);

  final BehaviorSubject<Duration> durationSubject = BehaviorSubject<Duration>.seeded(Duration.zero);

  final BehaviorSubject<QuestionState> questionState = BehaviorSubject.seeded(QuestionState.initial);

  void init() {
    _setupPlayerListeners();
    _loadAudio();
  }

  void dispose() {
    playerStateSubject.close();
    positionSubject.close();
    durationSubject.close();
    _player.dispose();
    questionState.close();
  }

  void _setupPlayerListeners() {
    _player.onPlayerStateChanged.listen((PlayerState state) {
      playerStateSubject.add(state);
    });

    _player.onDurationChanged.listen((Duration duration) {
      durationSubject.add(duration);
    });

    _player.onPositionChanged.listen((Duration position) {
      positionSubject.add(position);
    });

    _player.onPlayerComplete.listen((_) {
      playerStateSubject.add(PlayerState.stopped);
      positionSubject.add(Duration.zero);
    });
  }

  Future<void> _loadAudio() async {
    try {
      final audioPath = question.audioUrl;

      await _player.setSource(AssetSource(audioPath));
    } catch (_) {}
  }

  Future<void> play() async {
    try {
      if (playerStateSubject.valueOrNull == PlayerState.paused) {
        await _player.resume();
      } else {
        await _player.play(AssetSource(question.audioUrl));
      }
    } catch (_) {}
  }

  Future<void> pause() async {
    try {
      await _player.pause();
    } catch (_) {}
  }

  Future<void> stop() async {
    try {
      await _player.stop();
      positionSubject.add(Duration.zero);
    } catch (_) {}
  }

  Future<void> seek(Duration position) async {
    try {
      await _player.seek(position);
    } catch (_) {}
  }

  Future<void> replay() async {
    await stop();
    await Future.delayed(const Duration(milliseconds: 100));
    await play();
  }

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
}
