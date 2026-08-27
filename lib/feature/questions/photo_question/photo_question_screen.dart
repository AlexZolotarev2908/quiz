import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/data/models/question/question.dart';
import 'package:quiz/di/di_builder.dart';
import 'package:quiz/domain/quiz/quiz_manager.dart';

import 'photo_question_model.dart';
import 'photo_question_view.dart';

@RoutePage()
class PhotoQuestionScreen extends StatelessWidget {
  const PhotoQuestionScreen({super.key, required this.question});

  final PhotoQuestion question;

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (context) {
        return PhotoQuestionModel(quizManager: getIt<QuizManager>(), question: question, router: context.router)
          ..init();
      },
      dispose: (_, model) => model.dispose(),
      child: PhotoQuestionView(),
    );
  }
}
