import 'package:material_ui/material_ui.dart';

import 'right_to_equality_data.dart';

class ConstitutionalWrit {
  const ConstitutionalWrit({
    required this.name,
    required this.meaning,
    required this.explanation,
    required this.example,
    required this.icon,
  });

  final String name;
  final String meaning;
  final String explanation;
  final String example;
  final IconData icon;
}

abstract final class ConstitutionalRemediesData {
  static const ArticleLesson article32 = ArticleLesson(
    articleCode: 'Article 32',
    title: 'Right to Constitutional Remedies',
    simpleDefinition:
        'Article 32 gives every citizen the fundamental right to directly '
        'approach the Supreme Court if any of their fundamental rights are '
        'violated. Dr. B. R. Ambedkar called it the "heart and soul of the '
        'Constitution" because rights only matter when courts can enforce them. '
        'Citizens can also approach High Courts under Article 226.',
    realLifeExamples: [
      'If a person is unlawfully detained without a valid reason, their '
          'family can approach the court immediately to secure their release.',
      'If a government office unfairly blocks a citizen’s legal right, '
          'courts can step in and order the authority to follow the law.',
    ],
    keyTakeaway:
        'Article 32 turns written rights into enforceable protection through the courts.',
    icon: Icons.gavel_rounded,
  );

  static const List<ConstitutionalWrit> writs = [
    ConstitutionalWrit(
      name: 'Habeas Corpus',
      meaning: 'Produce the body',
      explanation:
          'Protects personal liberty by requiring authorities to bring a '
          'detained person before the court and prove the detention is legal.',
      example:
          'If someone is arrested secretly or held past 24 hours without being '
          'brought before a judge, the court can order their release.',
      icon: Icons.lock_open_rounded,
    ),
    ConstitutionalWrit(
      name: 'Mandamus',
      meaning: 'We command',
      explanation:
          'A court order directing a public official, government body, or '
          'lower court to perform a legal duty they are failing to do.',
      example:
          'If an office refuses to issue an eligible document without a valid '
          'reason, the court can command it to act lawfully.',
      icon: Icons.assignment_turned_in_outlined,
    ),
    ConstitutionalWrit(
      name: 'Prohibition',
      meaning: 'To forbid',
      explanation:
          'Issued by a higher court to stop a lower court or tribunal from '
          'acting beyond its legal authority while a case is still ongoing.',
      example:
          'If a local tribunal tries to hear a serious matter it has no power '
          'to decide, a higher court can stop it.',
      icon: Icons.block_rounded,
    ),
    ConstitutionalWrit(
      name: 'Certiorari',
      meaning: 'To be certified',
      explanation:
          'Issued by a higher court to review and cancel (quash) a decision '
          'already made by a lower court that exceeded its power or broke the '
          'law.',
      example:
          'If a lower authority passes an unfair order without hearing a '
          'person’s side, a higher court can cancel that order.',
      icon: Icons.fact_check_outlined,
    ),
    ConstitutionalWrit(
      name: 'Quo Warranto',
      meaning: 'By what authority',
      explanation:
          'Used to question a person’s legal right to hold a public office '
          'and stop someone from occupying a position they are not qualified '
          'for.',
      example:
          'If someone is appointed to a public post despite not meeting the '
          'required legal eligibility, the court can review the appointment.',
      icon: Icons.badge_outlined,
    ),
  ];
}
