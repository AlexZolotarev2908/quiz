import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:quiz/data/models/question/question.dart';

import 'photo_question_model.dart';

class PhotoQuestionView extends StatelessWidget {
  const PhotoQuestionView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final model = context.read<PhotoQuestionModel>();

    return LayoutBuilder(
      builder: (context, constraints) {
        final fontSize = constraints.maxHeight / 30;
        final spacing = constraints.maxHeight / 32;
        return Scaffold(
          body: SafeArea(
            child: Center(
              child: StreamBuilder(
                stream: model.questionState,
                initialData: model.questionState.valueOrNull,
                builder: (context, asyncSnapshot) {
                  final state = asyncSnapshot.data;
                  return Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Spacer(flex: 1),
                      StreamBuilder(
                        stream: model.quizManager.activePlayer,
                        initialData: model.quizManager.activePlayer.valueOrNull,
                        builder: (context, asyncSnapshot) {
                          final player = asyncSnapshot.data;

                          return Row(
                            children: [
                              Spacer(),
                              Text(
                                'Отвечает:\t${player?.name}',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: fontSize * 1.2,
                                  color: theme.colorScheme.onSecondary,
                                ),
                              ),
                              Gap(constraints.maxWidth / 20),
                            ],
                          );
                        },
                      ),
                      Spacer(flex: 1),
                      Expanded(
                        flex: 5,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(32),
                          child: Image.asset(model.question.imageUrl, fit: BoxFit.cover),
                        ),
                      ),
                      Spacer(flex: 1),
                      Text(
                        model.question.question,
                        style: TextStyle(fontWeight: FontWeight.w500, fontSize: fontSize * 1.25),
                      ),
                      if (state == QuestionState.checkingAnswer) ...[
                        Gap(spacing),
                        Text(
                          model.question.correctAnswer,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: fontSize * 1.15,
                            color: Colors.lightBlue,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                      Spacer(flex: 1),

                      if (state != null)
                        AnimatedSize(
                          duration: Duration(milliseconds: 500),
                          child: switch (state) {
                            QuestionState.initial => SizedBox(
                              width: constraints.maxWidth / 2,
                              child: ElevatedButton(
                                onPressed: model.checkAnswer,
                                child: Center(
                                  child: Text('Показать правильный ответ!', style: TextStyle(fontSize: fontSize * 1.2)),
                                ),
                              ),
                            ),

                            QuestionState.checkingAnswer => SizedBox(
                              width: constraints.maxWidth * 0.8,
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 4,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                                      onPressed: model.positiveAnswer,
                                      child: Center(
                                        child: Text('Правильный ответ', style: TextStyle(fontSize: fontSize * 1.2)),
                                      ),
                                    ),
                                  ),
                                  Spacer(),
                                  Expanded(
                                    flex: 4,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                                      onPressed: model.negativeAnswer,
                                      child: Center(
                                        child: Text('Ошибочный ответ', style: TextStyle(fontSize: fontSize * 1.2)),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          },
                        ),
                      Spacer(flex: 1),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
