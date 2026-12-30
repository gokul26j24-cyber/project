import 'package:material_ui/material_ui.dart';

import 'right_to_equality_data.dart';

abstract final class RightToReligionData {
  static const List<ArticleLesson> articles = [
    ArticleLesson(
      articleCode: 'Article 25',
      title: 'Freedom of Conscience & Practice',
      simpleDefinition:
          'Every person in India has the freedom to choose, follow, practice, '
          'and peacefully share any religion—or choose not to follow any '
          'religion. This freedom is subject to public order, morality, and '
          'health.',
      realLifeExamples: [
        'Citizens are free to pray at home, visit a temple, mosque, church, '
            'or gurudwara, and celebrate festivals peacefully.',
        'The government can still regulate safety during large religious '
            'gatherings to protect public health and order.',
      ],
      keyTakeaway:
          'Everyone can freely believe, practice, and share their faith peacefully.',
      icon: Icons.volunteer_activism_outlined,
    ),
    ArticleLesson(
      articleCode: 'Article 26',
      title: 'Freedom to Manage Religious Affairs',
      simpleDefinition:
          'Religious groups and denominations have the right to run their own '
          'religious and charitable institutions, manage their own religious '
          'matters, and own or maintain property lawfully.',
      realLifeExamples: [
        'A religious trust can build and run a community hospital, orphanage, '
            'or place of worship while following general laws.',
        'Community committees can organize annual religious events and '
            'manage donated funds responsibly.',
      ],
      keyTakeaway:
          'Religious communities can manage their own institutions lawfully.',
      icon: Icons.account_balance_outlined,
    ),
    ArticleLesson(
      articleCode: 'Article 27',
      title: 'No Forced Tax for Religion',
      simpleDefinition:
          'The government cannot force any person to pay taxes specifically '
          'to promote or maintain any particular religion. Public tax money '
          'must be used equally for all citizens, keeping India secular.',
      realLifeExamples: [
        'You cannot be charged a special tax meant only to fund one '
            'religion’s shrine or promotional activity.',
        'If the government charges a small fee for crowd safety or '
            'sanitation services at a public event, it is a service fee—not '
            'a religious tax.',
      ],
      keyTakeaway:
          'Public taxes cannot be forced to promote any single religion.',
      icon: Icons.receipt_long_outlined,
    ),
    ArticleLesson(
      articleCode: 'Article 28',
      title: 'Religious Instruction in Schools',
      simpleDefinition:
          'Schools fully funded by the government cannot provide religious '
          'instruction. In government-aided or recognized schools, no student '
          'can be forced to attend religious lessons or prayers without '
          'consent.',
      realLifeExamples: [
        'A government school teaches common subjects like science, history, '
            'and civics without teaching any one religion.',
        'If a government-aided private school holds a religious class, a '
            'student (or parent/guardian for minors) can choose not to attend.',
      ],
      keyTakeaway:
          'State-funded schools stay secular; students cannot be forced into religious classes.',
      icon: Icons.school_outlined,
    ),
  ];
}
