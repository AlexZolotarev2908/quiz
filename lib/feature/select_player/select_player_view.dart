import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'select_player_model.dart';

class SelectPlayerView extends StatelessWidget {
  const SelectPlayerView({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.read<SelectPlayerModel>();

    return StreamBuilder(
      stream: model.quizManager.allPlayers,
      initialData: model.quizManager.allPlayers.valueOrNull,
      builder: (context, asyncSnapshot) {
        final players = asyncSnapshot.data ?? [];
        return StreamBuilder(
          stream: model.currentPlayer,
          initialData: model.currentPlayer.valueOrNull,
          builder: (context, asyncSnapshot) {
            final activePlayer = asyncSnapshot.data;

            return Column(
              children: [
                LayoutBuilder(
                  builder: (context, constraints) {
                    final spacing = constraints.maxWidth / 36;

                    return GridView.builder(
                      padding: EdgeInsets.symmetric(horizontal: spacing, vertical: spacing / 2),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        childAspectRatio: 1,
                        mainAxisSpacing: spacing,
                        crossAxisSpacing: spacing,
                      ),
                      itemCount: players.length,
                      itemBuilder: (context, index) {
                        final player = players[index];
                        final selected = activePlayer == player;

                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(32),
                              child: Image.asset(player.avatar, fit: BoxFit.cover),
                            ),
                            if (selected)
                              ClipRRect(
                                borderRadius: BorderRadius.circular(32),
                                child: Container(
                                  color: Colors.green.withOpacity(0.85),
                                ),
                              ),
                          ],
                        );
                      },
                    );
                  },
                ),
                Spacer(flex: 2),
                SizedBox(
                  width: 800,
                  height: 70,
                  child: ElevatedButton(
                    onPressed: activePlayer == null ? model.start : null,
                    child: Center(child: Text('Выбрать игрока')),
                  ),
                ),
                Spacer(),
              ],
            );
          },
        );
      },
    );
  }
}
