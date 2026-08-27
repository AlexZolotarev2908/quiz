import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/data/models/question/question.dart';
import 'package:quiz/di/di_builder.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';

import 'audio_question_model.dart';
import 'audio_question_view.dart';

@RoutePage()
class AudioQuestionScreen extends StatelessWidget {
  const AudioQuestionScreen({super.key, required this.question});

  final AudioQuestion question;

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (context) {
        return AudioQuestionModel(quizManager: getIt<QuizManager>(), question: question, router: context.router)
          ..init();
      },
      dispose: (_, model) => model.dispose(),
      child: AudioQuestionView(),
    );
  }
}
