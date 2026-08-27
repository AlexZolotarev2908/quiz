import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/theme/app_theme.dart';

import 'player_detail_model.dart';

class PlayerDetailView extends StatefulWidget {
  const PlayerDetailView({super.key});

  @override
  State<PlayerDetailView> createState() => _PlayerDetailViewState();
}

class _PlayerDetailViewState extends State<PlayerDetailView> {
  @override
  Widget build(BuildContext context) {
    final model = context.read<PlayerDetailModel>();
    final player = model.playerStateController.player;
    final blur = model.playerStateController.blurValue;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Center(
              child: SizedBox(
                width: constraints.maxWidth / 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Spacer(),
                    AspectRatio(
                      aspectRatio: 1,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(32),
                        child: AnimatedBuilder(
                          animation: model.photoAnimation,
                          builder: (BuildContext context, Widget? child) {
                            return ImageFiltered(
                              imageFilter: ImageFilter.blur(
                                sigmaX: model.photoAnimation.value,
                                sigmaY: model.photoAnimation.value,
                              ),
                              child: Hero(
                                tag: '${player.name}-${player.avatar}',
                                flightShuttleBuilder: (context, animation, direction, fromHeroContext, toHeroContext) {
                                  model.heroAnimationCallback(direction);

                                  return ClipRRect(
                                    borderRadius: BorderRadius.circular(32),
                                    child: ImageFiltered(
                                      imageFilter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
                                      child: Image.asset(player.avatar, fit: BoxFit.cover),
                                    ),
                                  );
                                },
                                child: Image.asset(player.avatar, fit: BoxFit.cover),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    Spacer(),
                    StreamBuilder(
                      stream: model.textVisible,
                      builder: (context, asyncSnapshot) {
                        return Visibility(
                          visible: asyncSnapshot.data == true,
                          child: AnimatedBuilder(
                            animation: model.photoAnimation,
                            builder: (BuildContext context, Widget? child) {
                              return Text(
                                player.name.substring(0, model.nameAnimation.value.toInt()),
                                style: theme.textTheme.titleLarge?.copyWith(color: Colors.white),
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
          },
        ),
      ),
    );
  }
}
