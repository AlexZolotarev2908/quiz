import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:quiz/data/models/players/player.dart';

import 'results_model.dart';

class ResultsView extends StatelessWidget {
  const ResultsView({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.read<ResultsModel>();
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Spacer(),
            Text('Итоги!', style: theme.textTheme.titleLarge),
            Spacer(flex: 2),
            StreamBuilder(
              stream: model.quizManager.allPlayers,
              initialData: model.quizManager.allPlayers.valueOrNull,
              builder: (context, asyncSnapshot) {
                return Expanded(
                  flex: 16,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final padding = constraints.maxWidth / 12;
                      final allPlayers = List.from(asyncSnapshot.data ?? [])
                        ..sort((a, b) => b.playerPoints.compareTo(a.playerPoints));

                      final playerCount = allPlayers.length;

                      final spacing = constraints.maxHeight / 24;
                      final playerHeight = (constraints.maxHeight - (playerCount - 1) * spacing) / playerCount * 0.8;

                      return ListView.separated(
                        shrinkWrap: true,
                        padding: EdgeInsets.symmetric(horizontal: padding),
                        itemBuilder: (_, index) {
                          final player = allPlayers[index];

                          return SizedBox(
                            height: playerHeight,
                            child: _PlayerCard(player: player, index: index),
                          );
                        },
                        separatorBuilder: (_, __) => Gap(spacing),
                        itemCount: playerCount,
                      );
                    },
                  ),
                );
              },
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}

class _PlayerCard extends StatelessWidget {
  const _PlayerCard({required this.player, required this.index});

  final Player player;
  final int index;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final spacing = constraints.maxWidth / 25;
        final fontSize = constraints.minWidth / 40;

        final position = index + 1;

        final Color? positionColor = switch (position) {
          1 => Colors.amber,
          2 => Colors.grey,
          3 => Colors.brown,
          _ => null,
        };

        return Row(
          children: [
            Text(
              position.toString(),
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: fontSize * 1.1, color: positionColor),
            ),
            Gap(spacing),
            ClipRRect(
              borderRadius: BorderRadius.circular(32),
              child: AspectRatio(aspectRatio: 1, child: Image.asset(player.avatar, fit: BoxFit.cover)),
            ),
            Gap(spacing),
            Text(
              player.name,
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: fontSize,  color: positionColor),
            ),
            Spacer(),
            Text(
              player.playerPoints.toString(),
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: fontSize, color: positionColor),
            ),
            Gap(spacing * 2),
            Text(
              '${player.correctAnswers.length}',
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: fontSize, color: Colors.green),
            ),
            Text(
              ' / ${player.totalAnswers}',
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: fontSize),
            ),
          ],
        );
      },
    );
  }
}
