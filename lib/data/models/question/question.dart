import 'package:flutter/material.dart';

sealed class Question {
  final String question;
  final int points;
  final Duration? timeLimit;
  final QuestionAnswered answered;
  final String id;

  const Question({
    required this.question,
    required this.points,
    this.timeLimit,
    required this.answered,
    required this.id,
  });

  Question newState(bool correct) {
    return switch (this) {
      TextAnswerQuestion q => q.copyWith(answered: correct ? QuestionAnswered.positive : QuestionAnswered.negative),
      MultipleChoiceQuestion q => q.copyWith(answered: correct ? QuestionAnswered.positive : QuestionAnswered.negative),
      PhotoQuestion q => q.copyWith(answered: correct ? QuestionAnswered.positive : QuestionAnswered.negative),
      VideoQuestion q => q.copyWith(answered: correct ? QuestionAnswered.positive : QuestionAnswered.negative),
      AudioQuestion q => q.copyWith(answered: correct ? QuestionAnswered.positive : QuestionAnswered.negative),
    };
  }

  Color get questionColor {
    return switch (answered) {
      QuestionAnswered.positive => Colors.green,
      QuestionAnswered.negative => Colors.red,
      QuestionAnswered.none => Colors.transparent,
    };
  }

  bool get enable => answered == QuestionAnswered.none;
}

final class TextAnswerQuestion extends Question {
  final String correctAnswer;
  final String text;

  const TextAnswerQuestion({
    required this.text,
    required super.id,
    required super.question,
    required super.points,
    super.timeLimit,
    required this.correctAnswer,
    super.answered = QuestionAnswered.none,
  });

  TextAnswerQuestion copyWith({
    String? text,
    String? question,
    int? points,
    Duration? timeLimit,
    QuestionAnswered? answered,
    String? correctAnswer,
  }) {
    return TextAnswerQuestion(
      text: text ?? this.text,
      question: question ?? this.question,
      points: points ?? this.points,
      timeLimit: timeLimit ?? this.timeLimit,
      correctAnswer: correctAnswer ?? this.correctAnswer,
      answered: answered ?? this.answered,
      id: id,
    );
  }
}

final class MultipleChoiceQuestion extends Question {
  final List<QuestionOption> options;

  const MultipleChoiceQuestion({
    required super.id,
    required super.question,
    required super.points,
    super.timeLimit,
    required this.options,
    super.answered = QuestionAnswered.none,
  });

  MultipleChoiceQuestion copyWith({
    String? question,
    int? points,
    Duration? timeLimit,
    QuestionAnswered? answered,
    List<QuestionOption>? options,
  }) {
    return MultipleChoiceQuestion(
      question: question ?? this.question,
      points: points ?? this.points,
      timeLimit: timeLimit ?? this.timeLimit,
      options: options ?? this.options,
      answered: answered ?? this.answered,
      id: id,
    );
  }
}

final class PhotoQuestion extends Question {
  final String imageUrl;
  final String correctAnswer;

  const PhotoQuestion({
    required super.id,
    required super.question,
    required super.points,
    super.timeLimit,
    required this.imageUrl,
    required this.correctAnswer,
    super.answered = QuestionAnswered.none,
  });

  PhotoQuestion copyWith({
    String? question,
    int? points,
    Duration? timeLimit,
    QuestionAnswered? answered,
    String? imageUrl,
    String? correctAnswer,
  }) {
    return PhotoQuestion(
      question: question ?? this.question,
      points: points ?? this.points,
      timeLimit: timeLimit ?? this.timeLimit,
      imageUrl: imageUrl ?? this.imageUrl,
      answered: answered ?? this.answered,
      correctAnswer: correctAnswer ?? this.correctAnswer,
      id: id,
    );
  }
}

final class VideoQuestion extends Question {
  final String videoUrl;

  const VideoQuestion({
    required super.id,
    required super.question,
    required super.points,
    super.timeLimit,
    required this.videoUrl,
    super.answered = QuestionAnswered.none,
  });

  VideoQuestion copyWith({
    String? question,
    int? points,
    Duration? timeLimit,
    QuestionAnswered? answered,
    String? videoUrl,
  }) {
    return VideoQuestion(
      question: question ?? this.question,
      points: points ?? this.points,
      timeLimit: timeLimit ?? this.timeLimit,
      videoUrl: videoUrl ?? this.videoUrl,
      answered: answered ?? this.answered,
      id: id,
    );
  }
}

final class AudioQuestion extends Question {
  final String audioUrl;
  final String correctAnswer;

  const AudioQuestion({
    required super.id,
    required super.question,
    required super.points,
    super.timeLimit,
    required this.correctAnswer,
    required this.audioUrl,
    super.answered = QuestionAnswered.none,
  });

  AudioQuestion copyWith({
    String? question,
    int? points,
    Duration? timeLimit,
    QuestionAnswered? answered,
    String? audioUrl,
    String? correctAnswer,
  }) {
    return AudioQuestion(
      question: question ?? this.question,
      points: points ?? this.points,
      timeLimit: timeLimit ?? this.timeLimit,
      audioUrl: audioUrl ?? this.audioUrl,
      answered: answered ?? this.answered,
      correctAnswer: correctAnswer ?? this.correctAnswer,
      id: id,
    );
  }
}

class QuestionOption {
  final String value;
  final bool valid;

  const QuestionOption({required this.value, required this.valid});
}

enum QuestionAnswered { positive, negative, none }

enum QuestionState { initial, checkingAnswer }
