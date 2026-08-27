import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import 'multiple_choice_question_model.dart';

class MultipleChoiceQuestionView extends StatelessWidget {
  const MultipleChoiceQuestionView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final model = context.read<MultipleChoiceQuestionModel>();

    return LayoutBuilder(
      builder: (context, constraints) {
        final fontSize = constraints.maxHeight / 30;

        final spacing = constraints.maxWidth / 32;

        return Scaffold(
          body: SafeArea(
            child: Center(
              child: StreamBuilder(
                stream: model.selectedOption,
                initialData: model.selectedOption.valueOrNull,
                builder: (context, asyncSnapshot) {
                  final selectedOption = asyncSnapshot.data;
                  return IgnorePointer(
                    ignoring: selectedOption != null,
                    child: Column(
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
                        Text(
                          model.question.question,
                          style: TextStyle(fontWeight: FontWeight.w500, fontSize: fontSize),
                          textAlign: TextAlign.center,
                        ),
                        Spacer(flex: 1),
                        GridView.builder(
                          padding: EdgeInsets.symmetric(horizontal: spacing * 4),
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 16 / 6,
                            mainAxisSpacing: spacing,
                            crossAxisSpacing: spacing,
                          ),
                          itemCount: model.question.options.length,
                          itemBuilder: (context, index) {
                            final option = model.question.options[index];

                            final selected = option == selectedOption;

                            return ClipRRect(
                              borderRadius: BorderRadius.circular(32),
                              child: GestureDetector(
                                onDoubleTap: () => model.setAnswer(option),
                                behavior: HitTestBehavior.opaque,
                                child: AnimatedContainer(
                                  duration: Duration(seconds: 1),
                                  color: selected && option.valid || selectedOption != null && option.valid
                                      ? theme.colorScheme.secondary
                                      : selected && option.valid == false
                                      ? theme.colorScheme.primary
                                      : Colors.blue,
                                  child: Center(
                                    child: Text(
                                      option.value,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: fontSize * 1.5,
                                        color: Colors.white,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        Spacer(flex: 1),
                      ],
                    ),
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
