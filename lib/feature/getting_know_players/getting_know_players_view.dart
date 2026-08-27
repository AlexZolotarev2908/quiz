import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import 'components/player_state_controller.dart';
import 'getting_know_players_model.dart';

class GettingKnowPlayersView extends StatelessWidget {
  const GettingKnowPlayersView({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.read<GettingKnowPlayersModel>();
    final theme = Theme.of(context);

    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final horizontalSpacing = constraints.maxWidth / 10;
              final verticalSpacing = constraints.maxHeight / 16;

              return CustomScrollView(
                slivers: [
                  SliverAppBar(
                    toolbarHeight: verticalSpacing * 2.2,
                    automaticallyImplyLeading: false,
                    centerTitle: true,
                    title: Text('Пришло время познакомиться ❤️', style: theme.textTheme.titleLarge,),
                    actions: [
                      StreamBuilder(
                        stream: model.startQuiz,
                        builder: (context, asyncSnapshot) {
                          final enable = asyncSnapshot.data == true;

                          return AnimatedSwitcher(
                            duration: const Duration(milliseconds: 500),
                            child: enable
                                ? TextButton(
                                    onPressed: model.start,
                                    child: Text(
                                      ' Стартуем 🚀🚀🚀 ',
                                      style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.primary),
                                    ),
                                  )
                                : SizedBox.shrink(),
                          );
                        },
                      ),
                      Gap(horizontalSpacing),
                    ],
                  ),
                  StreamBuilder(
                    stream: model.playerStateControllers,
                    initialData: model.playerStateControllers.valueOrNull,
                    builder: (context, asyncSnapshot) {
                      final players = asyncSnapshot.data ?? [];

                      return SliverPadding(
                        padding: EdgeInsets.symmetric(horizontal: horizontalSpacing),
                        sliver: SliverGrid.builder(
                          itemCount: players.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            crossAxisSpacing: horizontalSpacing / 2,
                            mainAxisSpacing: verticalSpacing,
                            childAspectRatio: 10 / 12,
                          ),
                          itemBuilder: (context, index) {
                            final playerStateController = players[index];
                            return _PlayerCard(playerStateController: playerStateController);
                          },
                        ),
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _PlayerCard extends StatelessWidget {
  const _PlayerCard({required this.playerStateController});

  final PlayerStateController playerStateController;

  @override
  Widget build(BuildContext context) {
    final model = context.read<GettingKnowPlayersModel>();
    final player = playerStateController.player;
    final blur = playerStateController.blurValue;
    final theme = Theme.of(context);

    return StreamBuilder(
      stream: playerStateController.enable,
      initialData: playerStateController.enable.valueOrNull,
      builder: (context, asyncSnapshot) {
        final enable = asyncSnapshot.data == true;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: enable ? 0 : blur, sigmaY: enable ? 0 : blur),
                  child: Hero(
                    tag: '${player.name}-${player.avatar}',
                    child: Image.asset(player.avatar, fit: BoxFit.cover),
                  ),
                ),
              ),
            ),
            Spacer(),
            ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: enable ? 0 : blur, sigmaY: enable ? 0 : blur),
              child: StreamBuilder(
                stream: playerStateController.textVisible,
                initialData: playerStateController.textVisible.valueOrNull,
                builder: (context, asyncSnapshot) {
                  final visible = asyncSnapshot.data == true;

                  return Visibility(
                    visible: visible,
                    child: Text(player.name, style: theme.textTheme.bodyMedium),
                  );
                },
              ),
            ),
            Spacer(),
          ],
        );
      },
    );
  }
}
