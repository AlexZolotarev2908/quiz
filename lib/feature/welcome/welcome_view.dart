import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import 'welcome_model.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {

    final model = context.read<WelcomeModel>();

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final fontSize = constraints.maxHeight / 24;
          final spacing = constraints.maxWidth / 6;

          return SafeArea(
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Spacer(flex: 2),
                  Text(
                    'Друзья, с Новым годом! 🥳',
                    style: TextStyle(fontSize: fontSize * 1.25, fontWeight: FontWeight.w700),
                    textAlign: TextAlign.center,
                  ),
                  Spacer(),
                  Text(
                    'Готовы проверить, чья память — просто архив различных хитов и не только?\n\n'
                    'Прямо сейчас стартует наша Музыкальная Новогодняя Викторина!\n\n'
                    'Угадываем песни, вспоминаем строчки, ноутим исполнителей!\n\n\n'
                    'Готовы? Тогда погнали!',
                    style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w500),
                    textAlign: TextAlign.center,
                  ),
                  Spacer(flex: 3),
                  SizedBox(
                    width: constraints.maxWidth / 2,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      onPressed: model.start,
                      child: Center(child: Text('ПОГНАЛИ!')),
                    ),
                  ),
                  Spacer(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
