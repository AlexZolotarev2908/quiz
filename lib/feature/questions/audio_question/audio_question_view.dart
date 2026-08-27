import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:quiz/data/models/question/question.dart';

import 'audio_question_model.dart';

class AudioQuestionView extends StatelessWidget {
  const AudioQuestionView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final model = context.read<AudioQuestionModel>();

    return LayoutBuilder(
      builder: (context, constraints) {
        final fontSize = constraints.maxHeight / 30;
        final iconSize = constraints.maxHeight / 16;
        final spacing = constraints.maxHeight / 24;

        return Scaffold(
          body: SafeArea(
            child: Center(
              child: StreamBuilder(
                stream: model.questionState,
                initialData: model.questionState.valueOrNull,
                builder: (context, asyncSnapshot) {
                  final state = asyncSnapshot.data;
                  return Column(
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
                      Spacer(flex: 2),
                      StreamBuilder<Duration>(
                        stream: model.durationSubject,
                        builder: (context, durationSnapshot) {
                          final duration = durationSnapshot.data ?? Duration.zero;

                          return StreamBuilder<Duration>(
                            stream: model.positionSubject,
                            builder: (context, positionSnapshot) {
                              final position = positionSnapshot.data ?? Duration.zero;
                              final progress = duration.inMilliseconds > 0
                                  ? position.inMilliseconds / duration.inMilliseconds
                                  : 0.0;

                              return Padding(
                                padding: EdgeInsets.symmetric(horizontal: constraints.maxWidth / 16),
                                child: Column(
                                  children: [
                                    Slider(
                                      value: progress,
                                      onChanged: (value) {
                                        final newPosition = Duration(
                                          milliseconds: (value * duration.inMilliseconds).round(),
                                        );
                                        model.seek(newPosition);
                                      },
                                      activeColor: theme.colorScheme.primary,
                                      inactiveColor: theme.colorScheme.onSecondary,
                                    ),
                                    Gap(spacing),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(_formatDuration(position), style: TextStyle(fontSize: fontSize * 0.7)),
                                        Text(_formatDuration(duration), style: TextStyle(fontSize: fontSize * 0.7)),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                      Gap(spacing),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            onPressed: model.replay,
                            icon: const Icon(Icons.replay),
                            iconSize: iconSize,
                            tooltip: 'Перезапустить',
                          ),
                          Gap(spacing * 2),
                          StreamBuilder<PlayerState>(
                            stream: model.playerStateSubject,
                            builder: (context, snapshot) {
                              final isPlaying = snapshot.data == PlayerState.playing;

                              return IconButton(
                                onPressed: isPlaying ? model.pause : model.play,
                                icon: Icon(isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled),
                                iconSize: iconSize * 1.5,
                                color: isPlaying ? theme.colorScheme.primary : theme.colorScheme.secondary,
                                tooltip: isPlaying ? 'Пауза' : 'Воспроизвести',
                              );
                            },
                          ),
                          Gap(spacing * 2),
                          IconButton(
                            onPressed: model.stop,
                            icon: const Icon(Icons.stop_circle),
                            iconSize: iconSize,
                            tooltip: 'Остановить',
                          ),
                        ],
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

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
