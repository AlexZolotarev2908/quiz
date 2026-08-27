import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:quiz/feature/quiz/quiz_model.dart';

class QuizView extends StatelessWidget {
  const QuizView({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.read<QuizModel>();
    final theme = Theme.of(context);

    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: StreamBuilder(
            stream: model.quizManager.quizState,
            initialData: model.quizManager.quizState.valueOrNull,
            builder: (context, asyncSnapshot) {
              final table = asyncSnapshot.data;

              if (table == null) return Center(child: CircularProgressIndicator());

              final rows = table.questionGroups;
              final maxColumns = rows.map((e) => e.questions.length).max + 1;

              final active = table.questionGroups.any((g) => g.questions.any((q) => q.enable));

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
                    child: StreamBuilder(
                      stream: model.quizManager.activePlayer,
                      initialData: model.quizManager.activePlayer.valueOrNull,
                      builder: (context, asyncSnapshot) {
                        final player = asyncSnapshot.data;

                        return Row(
                          children: [
                            Spacer(),
                            Expanded(
                              flex: 2,
                              child: player == null
                                  ? ElevatedButton(
                                      onPressed: model.selectPlayer,
                                      child: Center(child: Text('Выбрать игрока')),
                                    )
                                  : Center(
                                      child: Text(
                                        'Активный игрок - ${player.name}',
                                        style: theme.textTheme.titleLarge?.copyWith(color: theme.colorScheme.secondary),
                                      ),
                                    ),
                            ),
                            Expanded(
                              child: Center(
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 500),
                                  child: active == false
                                      ? TextButton(
                                          onPressed: model.results,
                                          child: Text(
                                            ' Подведем итоги 🚀🚀🚀',
                                            style: theme.textTheme.bodyMedium?.copyWith(
                                              color: theme.colorScheme.primary,
                                            ),
                                          ),
                                        )
                                      : SizedBox.shrink(),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final maxRowHeight = constraints.maxHeight / rows.length;
                        final fontSize = constraints.maxHeight / 25;
                        final border = constraints.maxHeight / 150;

                        return Table(
                          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                          border: TableBorder.symmetric(
                            inside: BorderSide(color: Colors.black, width: border),
                            outside: BorderSide(color: Colors.black, width: border),
                          ),
                          columnWidths: {for (int i = 0; i < maxColumns; i++) i: FlexColumnWidth(i == 0 ? 2 : 1)},
                          children: rows.map((row) {
                            return TableRow(
                              children: List.generate(maxColumns, (colIndex) {
                                final text = colIndex == 0 ? row.title : row.questions[colIndex - 1].points.toString();
                                final color = colIndex == 0 ? null : row.questions[colIndex - 1].questionColor;

                                return GestureDetector(
                                  onTap: colIndex > 0 && row.questions[colIndex - 1].enable
                                      ? () => model.openQuestion(row.questions[colIndex - 1])
                                      : null,
                                  behavior: HitTestBehavior.opaque,
                                  child: Container(
                                    color: color,
                                    height: maxRowHeight,
                                    child: Center(
                                      child: Text(
                                        text,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: colIndex == 0 ? fontSize * 1.1 : fontSize,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            );
                          }).toList(),
                        );
                      },
                    ),
                  ),
                  Gap(64),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
