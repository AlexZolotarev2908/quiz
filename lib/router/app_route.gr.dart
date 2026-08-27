// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i12;
import 'package:flutter/material.dart' as _i13;
import 'package:quiz/data/models/question/question.dart' as _i14;
import 'package:quiz/feature/getting_know_players/components/player_state_controller.dart'
    as _i15;
import 'package:quiz/feature/getting_know_players/getting_know_players_screen.dart'
    as _i2;
import 'package:quiz/feature/player_detail/player_detail_screen.dart' as _i5;
import 'package:quiz/feature/questions/audio_question/audio_question_screen.dart'
    as _i1;
import 'package:quiz/feature/questions/multiple_choice_question/multiple_choice_question_screen.dart'
    as _i3;
import 'package:quiz/feature/questions/photo_question/photo_question_screen.dart'
    as _i4;
import 'package:quiz/feature/questions/text_answer_question/text_answer_question_screen.dart'
    as _i9;
import 'package:quiz/feature/questions/video_question/video_question_screen.dart'
    as _i10;
import 'package:quiz/feature/quiz/quiz_screen.dart' as _i6;
import 'package:quiz/feature/results/results_screen.dart' as _i7;
import 'package:quiz/feature/select_player/select_player_screen.dart' as _i8;
import 'package:quiz/feature/welcome/welcome_screen.dart' as _i11;

/// generated route for
/// [_i1.AudioQuestionScreen]
class AudioQuestionRoute extends _i12.PageRouteInfo<AudioQuestionRouteArgs> {
  AudioQuestionRoute({
    _i13.Key? key,
    required _i14.AudioQuestion question,
    List<_i12.PageRouteInfo>? children,
  }) : super(
         AudioQuestionRoute.name,
         args: AudioQuestionRouteArgs(key: key, question: question),
         initialChildren: children,
       );

  static const String name = 'AudioQuestionRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AudioQuestionRouteArgs>();
      return _i1.AudioQuestionScreen(key: args.key, question: args.question);
    },
  );
}

class AudioQuestionRouteArgs {
  const AudioQuestionRouteArgs({this.key, required this.question});

  final _i13.Key? key;

  final _i14.AudioQuestion question;

  @override
  String toString() {
    return 'AudioQuestionRouteArgs{key: $key, question: $question}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AudioQuestionRouteArgs) return false;
    return key == other.key && question == other.question;
  }

  @override
  int get hashCode => key.hashCode ^ question.hashCode;
}

/// generated route for
/// [_i2.GettingKnowPlayersScreen]
class GettingKnowPlayersRoute extends _i12.PageRouteInfo<void> {
  const GettingKnowPlayersRoute({List<_i12.PageRouteInfo>? children})
    : super(GettingKnowPlayersRoute.name, initialChildren: children);

  static const String name = 'GettingKnowPlayersRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i2.GettingKnowPlayersScreen();
    },
  );
}

/// generated route for
/// [_i3.MultipleChoiceQuestionScreen]
class MultipleChoiceQuestionRoute
    extends _i12.PageRouteInfo<MultipleChoiceQuestionRouteArgs> {
  MultipleChoiceQuestionRoute({
    _i13.Key? key,
    required _i14.MultipleChoiceQuestion question,
    List<_i12.PageRouteInfo>? children,
  }) : super(
         MultipleChoiceQuestionRoute.name,
         args: MultipleChoiceQuestionRouteArgs(key: key, question: question),
         initialChildren: children,
       );

  static const String name = 'MultipleChoiceQuestionRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MultipleChoiceQuestionRouteArgs>();
      return _i3.MultipleChoiceQuestionScreen(
        key: args.key,
        question: args.question,
      );
    },
  );
}

class MultipleChoiceQuestionRouteArgs {
  const MultipleChoiceQuestionRouteArgs({this.key, required this.question});

  final _i13.Key? key;

  final _i14.MultipleChoiceQuestion question;

  @override
  String toString() {
    return 'MultipleChoiceQuestionRouteArgs{key: $key, question: $question}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MultipleChoiceQuestionRouteArgs) return false;
    return key == other.key && question == other.question;
  }

  @override
  int get hashCode => key.hashCode ^ question.hashCode;
}

/// generated route for
/// [_i4.PhotoQuestionScreen]
class PhotoQuestionRoute extends _i12.PageRouteInfo<PhotoQuestionRouteArgs> {
  PhotoQuestionRoute({
    _i13.Key? key,
    required _i14.PhotoQuestion question,
    List<_i12.PageRouteInfo>? children,
  }) : super(
         PhotoQuestionRoute.name,
         args: PhotoQuestionRouteArgs(key: key, question: question),
         initialChildren: children,
       );

  static const String name = 'PhotoQuestionRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PhotoQuestionRouteArgs>();
      return _i4.PhotoQuestionScreen(key: args.key, question: args.question);
    },
  );
}

class PhotoQuestionRouteArgs {
  const PhotoQuestionRouteArgs({this.key, required this.question});

  final _i13.Key? key;

  final _i14.PhotoQuestion question;

  @override
  String toString() {
    return 'PhotoQuestionRouteArgs{key: $key, question: $question}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PhotoQuestionRouteArgs) return false;
    return key == other.key && question == other.question;
  }

  @override
  int get hashCode => key.hashCode ^ question.hashCode;
}

/// generated route for
/// [_i5.PlayerDetailScreen]
class PlayerDetailRoute extends _i12.PageRouteInfo<PlayerDetailRouteArgs> {
  PlayerDetailRoute({
    _i13.Key? key,
    required _i15.PlayerStateController playerStateController,
    List<_i12.PageRouteInfo>? children,
  }) : super(
         PlayerDetailRoute.name,
         args: PlayerDetailRouteArgs(
           key: key,
           playerStateController: playerStateController,
         ),
         initialChildren: children,
       );

  static const String name = 'PlayerDetailRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PlayerDetailRouteArgs>();
      return _i5.PlayerDetailScreen(
        key: args.key,
        playerStateController: args.playerStateController,
      );
    },
  );
}

class PlayerDetailRouteArgs {
  const PlayerDetailRouteArgs({this.key, required this.playerStateController});

  final _i13.Key? key;

  final _i15.PlayerStateController playerStateController;

  @override
  String toString() {
    return 'PlayerDetailRouteArgs{key: $key, playerStateController: $playerStateController}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PlayerDetailRouteArgs) return false;
    return key == other.key &&
        playerStateController == other.playerStateController;
  }

  @override
  int get hashCode => key.hashCode ^ playerStateController.hashCode;
}

/// generated route for
/// [_i6.QuizScreen]
class QuizRoute extends _i12.PageRouteInfo<void> {
  const QuizRoute({List<_i12.PageRouteInfo>? children})
    : super(QuizRoute.name, initialChildren: children);

  static const String name = 'QuizRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i6.QuizScreen();
    },
  );
}

/// generated route for
/// [_i7.ResultsScreen]
class ResultsRoute extends _i12.PageRouteInfo<void> {
  const ResultsRoute({List<_i12.PageRouteInfo>? children})
    : super(ResultsRoute.name, initialChildren: children);

  static const String name = 'ResultsRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i7.ResultsScreen();
    },
  );
}

/// generated route for
/// [_i8.SelectPlayerScreen]
class SelectPlayerRoute extends _i12.PageRouteInfo<void> {
  const SelectPlayerRoute({List<_i12.PageRouteInfo>? children})
    : super(SelectPlayerRoute.name, initialChildren: children);

  static const String name = 'SelectPlayerRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i8.SelectPlayerScreen();
    },
  );
}

/// generated route for
/// [_i9.TextAnswerScreen]
class TextAnswerRoute extends _i12.PageRouteInfo<TextAnswerRouteArgs> {
  TextAnswerRoute({
    _i13.Key? key,
    required _i14.TextAnswerQuestion question,
    List<_i12.PageRouteInfo>? children,
  }) : super(
         TextAnswerRoute.name,
         args: TextAnswerRouteArgs(key: key, question: question),
         initialChildren: children,
       );

  static const String name = 'TextAnswerRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TextAnswerRouteArgs>();
      return _i9.TextAnswerScreen(key: args.key, question: args.question);
    },
  );
}

class TextAnswerRouteArgs {
  const TextAnswerRouteArgs({this.key, required this.question});

  final _i13.Key? key;

  final _i14.TextAnswerQuestion question;

  @override
  String toString() {
    return 'TextAnswerRouteArgs{key: $key, question: $question}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TextAnswerRouteArgs) return false;
    return key == other.key && question == other.question;
  }

  @override
  int get hashCode => key.hashCode ^ question.hashCode;
}

/// generated route for
/// [_i10.VideoQuestionScreen]
class VideoQuestionRoute extends _i12.PageRouteInfo<VideoQuestionRouteArgs> {
  VideoQuestionRoute({
    _i13.Key? key,
    required _i14.VideoQuestion question,
    List<_i12.PageRouteInfo>? children,
  }) : super(
         VideoQuestionRoute.name,
         args: VideoQuestionRouteArgs(key: key, question: question),
         initialChildren: children,
       );

  static const String name = 'VideoQuestionRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<VideoQuestionRouteArgs>();
      return _i10.VideoQuestionScreen(key: args.key, question: args.question);
    },
  );
}

class VideoQuestionRouteArgs {
  const VideoQuestionRouteArgs({this.key, required this.question});

  final _i13.Key? key;

  final _i14.VideoQuestion question;

  @override
  String toString() {
    return 'VideoQuestionRouteArgs{key: $key, question: $question}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! VideoQuestionRouteArgs) return false;
    return key == other.key && question == other.question;
  }

  @override
  int get hashCode => key.hashCode ^ question.hashCode;
}

/// generated route for
/// [_i11.WelcomeScreen]
class WelcomeRoute extends _i12.PageRouteInfo<void> {
  const WelcomeRoute({List<_i12.PageRouteInfo>? children})
    : super(WelcomeRoute.name, initialChildren: children);

  static const String name = 'WelcomeRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i11.WelcomeScreen();
    },
  );
}
