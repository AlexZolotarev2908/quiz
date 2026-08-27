import 'package:quiz/data/models/question/question.dart';
import 'package:quiz/data/models/question/question_group.dart';
import 'package:quiz/data/models/question/quiz.dart';
import 'package:uuid/uuid.dart';

final quizMock = Quiz(
  questionGroups: [
    QuestionGroup(
      title: 'MA... 😋',
      questions: [
        TextAnswerQuestion(
          text:
              'Мы меняем города\nОбстоятельства на сон\nОткровенная вчера\nТы сегодня мне никто\n'
              'Отпечатки на руках\nЗаводной магнитофон\nВремя — тихая вода\nУтекающая вон',
          points: 100,
          correctAnswer: 'Matrang - Медуза',
          question: 'Как называется данная песня ИЛИ кто её исполнитель?',
          id: Uuid().v4(),
        ),
        PhotoQuestion(
          points: 200,
          correctAnswer: 'Markul - Great Depression',
          question: 'Угадайте альбом по обложке!',
          id: Uuid().v4(),
          imageUrl: 'assets/images/markul_depression.jpeg',
        ),
        AudioQuestion(
          points: 300,
          correctAnswer: 'MAYOT, OG Buda, 17 SEVENTEEN - Вина',
          question: '..., OG Buda, 17 SEVENTEEN - Вина\n\nУгадайте скрытого исполнителя!',
          id: Uuid().v4(),
          audioUrl: 'audios/vina.mp3',
        ),
        MultipleChoiceQuestion(
          points: 500,
          question: 'Сколько треков в альбоме Markul - Sense Of Human?',
          id: Uuid().v4(),
          options: [
            QuestionOption(value: '14', valid: false),
            QuestionOption(value: '18', valid: false),
            QuestionOption(value: '18', valid: false),
            QuestionOption(value: '20', valid: true),
          ],
        ),
        TextAnswerQuestion(
          text:
              'Фары мимо фонарей, рулю мимо аллей\nНаши роли на время, не робей и не болей\n'
              'Солнце будто Картье - светит там, где нас нет\nВ наших планах титры под малиновый рассвет',
          points: 700,
          correctAnswer: 'MACAN - Hollywood',
          question: 'Как называется данная песня И кто её исполнитель?',
          id: Uuid().v4(),
        ),
      ],
    ),
    QuestionGroup(
      title: '2K17 🥰',
      questions: [
        PhotoQuestion(
          points: 100,
          correctAnswer: 'T-Fest Х Скриптонит - Ламбада',
          question: 'Угадайте трек или исполнителей по картинке из клипа!',
          id: Uuid().v4(),
          imageUrl: 'assets/images/lambada.png',
        ),
        AudioQuestion(
          points: 200,
          correctAnswer: 'PHARAOH - Дико, например',
          question: 'Как называется данная песня И кто её исполнитель?',
          id: Uuid().v4(),
          audioUrl: 'audios/diko.mp3',
        ),
        AudioQuestion(
          points: 300,
          correctAnswer: 'Miyagi & Эндшпиль - Половина моя',
          question: 'Как называется данная песня И кто её исполнители?',
          id: Uuid().v4(),
          audioUrl: 'audios/Miyagi_polovina.mp3',
        ),
        MultipleChoiceQuestion(
          points: 500,
          question:
              'Здесь самый-самый тёмный свет фонарей\nЗдесь самый-самый громкий звук для людей\n\n'
              'Укажите из какого трека данные слова!',
          id: Uuid().v4(),
          options: [
            QuestionOption(value: 'ATL - Удобрением', valid: false),
            QuestionOption(value: 'Mnogoznaal - Метель', valid: false),
            QuestionOption(value: 'Oxxxymiron - Признаки жизни', valid: false),
            QuestionOption(value: 'Грибы - Копы', valid: true),
          ],
        ),
        TextAnswerQuestion(
          text:
              'Просто забери себя, прощай, oh yeah\n'
              'Я не хочу видеть тебя\n'
              'Я тебя проведу, но знай, что больше не хочу быть поближе\n'
              'Я тебя украл когда-то, но я верну тебя, ...',
          points: 700,
          correctAnswer: 'T-Fest - Улети',
          question: 'Как называется данная песня И кто её исполнитель?',
          id: Uuid().v4(),
        ),
      ],
    ),
    QuestionGroup(
      title: 'Актуально 🤨',
      questions: [
        TextAnswerQuestion(
          text:
              'Сгораю на губах твоих бордовым цветом\nИ ломай меня, как ломят сигареты\n'
              'Сколько ни беги, всё повторится вновь\nТам, где умирает ненависть, рождается любовь',
          points: 100,
          correctAnswer: 'Ваня Дмитриенко - Шёлк',
          question: 'Как называется данная песня ИЛИ кто её исполнитель?',
          id: Uuid().v4(),
        ),
        AudioQuestion(
          points: 200,
          correctAnswer: 'ICEGERGERT, Zivert - БАНК',
          question: 'Как называется данная песня И кто её исполнители?',
          id: Uuid().v4(),
          audioUrl: 'audios/bank.mp3',
        ),
        MultipleChoiceQuestion(
          points: 300,
          question: 'У него 8 849 138 слушателей в месяц. Кто этот исполнитель?',
          id: Uuid().v4(),
          options: [
            QuestionOption(value: 'Macan', valid: false),
            QuestionOption(value: 'ЛСП', valid: true),
            QuestionOption(value: 'MORGENSHTERN', valid: false),
            QuestionOption(value: 'Oxxxymiron', valid: false),
          ],
        ),
        TextAnswerQuestion(
          text:
              'Пока ты в Монте-Карло (О, да) жевала трюфеля\nЛениво, будто коала листья эвкалипта (У-у-у)\n'
              'Я вкалывал, как папа Карло (Папа Карл я), — и вуаля:\nРядом со мной ...',
          points: 500,
          correctAnswer: 'ЛСП - Шиншиллы',
          question: 'Как называется данная песня И кто её исполнитель?',
          id: Uuid().v4(),
        ),
        PhotoQuestion(
          points: 700,
          correctAnswer: 'Jakone, Kiliana - Жиганская',
          question: 'Как называется скрытая песня ИЛИ кто её исполнитель?',
          id: Uuid().v4(),
          imageUrl: 'assets/images/tops.png',
        ),
      ],
    ),
    QuestionGroup(
      title: 'Не стыдно знать 😎',
      questions: [
        MultipleChoiceQuestion(
          points: 100,
          question: 'Кому принадлжеит трек "Либералы"?',
          id: Uuid().v4(),
          options: [
            QuestionOption(value: 'ICEGERGERT', valid: true),
            QuestionOption(value: 'Mnogoznaal', valid: false),
            QuestionOption(value: 'Каста', valid: false),
            QuestionOption(value: 'Хаски', valid: false),
          ],
        ),
        PhotoQuestion(
          points: 200,
          correctAnswer: 'Жить в кайф',
          question: 'Как называется альбом с такой обложкой?',
          id: Uuid().v4(),
          imageUrl: 'assets/images/korzh.jpg',
        ),
        PhotoQuestion(
          points: 300,
          correctAnswer: 'Бонд с кнопкой',
          question: 'Какому исполнителю принадлежит эта обложка?',
          id: Uuid().v4(),
          imageUrl: 'assets/images/bond.jpeg',
        ),
        AudioQuestion(
          points: 500,
          correctAnswer: 'Дискотека Авария - Новогодняя',
          question: 'Как называется данная песня И кто её исполнитель?',
          id: Uuid().v4(),
          audioUrl: 'audios/novyi_god.mp3',
        ),
        TextAnswerQuestion(
          text:
              'И пусть невзгоды унесут именно нас с тобой\n'
              'Останься моей подругой слизывать соль морскую\n'
              'Один миг с тобой чего только стоит',
          points: 700,
          correctAnswer: 'Макс Корж - Стань',
          question: 'Как называется данная песня И кто её исполнитель?',
          id: Uuid().v4(),
        ),
      ],
    ),
    QuestionGroup(
      title: 'Авторский пак 😈',
      questions: [
        PhotoQuestion(
          points: 100,
          correctAnswer:
              'Порнофильмы\n «Россия для грустных», «Для пацанов и девчонок», «Русский Христос»,\n'
              '«Система», «Я так боюсь», «Надежда», «Песни громче бомб»,«В диапазоне»,\n'
              '«Никто не вспомнит», «Выйди из комнаты», «Только ты», «Давай притворимся»,\n'
              '«Я так соскучился», «Перемены»',
          question: 'Назовите название группы или название любого трека с такой обложкой?',
          id: Uuid().v4(),
          imageUrl: 'assets/images/films.jpg',
        ),
        AudioQuestion(
          points: 200,
          question: 'Назовите минимум трех исполнителей!',
          id: Uuid().v4(),
          audioUrl: 'audios/KONSTRUKT.mp3',
          correctAnswer: 'Oxxxymiron feat. PORCHY, May Wave, JEEMBO,\nLoqiemean, Thomas Mraz, TVETH, SOULOUD, Markul',
        ),
        AudioQuestion(
          points: 300,
          question: 'Назовите ВСЕХ исполнителей!',
          id: Uuid().v4(),
          audioUrl: 'audios/plov_oxy.mp3',
          correctAnswer: 'Пловчик feat oxxxymiron',
        ),
        MultipleChoiceQuestion(
          points: 500,
          question: 'Укажите верный порядок треков в альбоме Горгород!',
          id: Uuid().v4(),
          options: [
            QuestionOption(value: 'Полигон\nКолыбельная\nСлово мэра', valid: false),
            QuestionOption(value: 'Переплетено\nНакануне\nПолигон', valid: false),
            QuestionOption(value: 'Девочка Пиздец\nКем ты стал\nНакануне', valid: false),
            QuestionOption(value: 'Переплетено\nКолыбельная\nПолигон', valid: true),
          ],
        ),
        MultipleChoiceQuestion(
          points: 700,
          question:
              'Прёт; это так, а мы впятером\nТо в Сибири где-то, то где-то под Питером\n'
              'Пейте ром в кругу друзей ваших давнишних:\nАндрея, Юры, Влада, ... и Миши\n\n'
              'Какое имя скрыто?\n',
          id: Uuid().v4(),
          options: [
            QuestionOption(value: 'Кирилла', valid: false),
            QuestionOption(value: 'Сергея', valid: false),
            QuestionOption(value: 'Антона', valid: true),
            QuestionOption(value: 'Димы', valid: false),
          ],
        ),
      ],
    ),
  ],
);
