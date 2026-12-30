import 'package:material_ui/material_ui.dart';

class FundamentalRight {
  const FundamentalRight({
    required this.number,
    required this.title,
    required this.articles,
    required this.shortDescription,
    required this.keyPoints,
    required this.icon,
  });

  final String number;
  final String title;
  final String articles;
  final String shortDescription;
  final List<String> keyPoints;
  final IconData icon;
}

abstract final class FundamentalRightsData {
  static const List<FundamentalRight> all = [
    FundamentalRight(
      number: '01',
      title: 'Right to Equality',
      articles: 'Articles 14–18',
      shortDescription:
          'Guarantees equal treatment before the law and prohibits '
          'discrimination on grounds of religion, race, caste, sex, or place '
          'of birth.',
      keyPoints: [
        'Equality before law and equal protection of laws (Art. 14)',
        'No discrimination by the state (Art. 15)',
        'Equal opportunity in public employment (Art. 16)',
        'Abolition of untouchability and titles (Art. 17–18)',
      ],
      icon: Icons.balance_rounded,
    ),
    FundamentalRight(
      number: '02',
      title: 'Right to Freedom',
      articles: 'Articles 19–22',
      shortDescription:
          'Protects freedom of speech, assembly, movement, profession, and '
          'the fundamental right to life and personal liberty.',
      keyPoints: [
        'Six democratic freedoms including speech and movement (Art. 19)',
        'Protection against unfair conviction (Art. 20)',
        'Right to life, personal liberty, and education (Art. 21 & 21A)',
        'Protection against arbitrary arrest and detention (Art. 22)',
      ],
      icon: Icons.record_voice_over_outlined,
    ),
    FundamentalRight(
      number: '03',
      title: 'Right Against Exploitation',
      articles: 'Articles 23–24',
      shortDescription:
          'Prohibits human trafficking, forced labor, and the employment of '
          'children in factories, mines, and hazardous work.',
      keyPoints: [
        'Bans trafficking in human beings and forced labor (Art. 23)',
        'Prohibits child labor below age 14 in hazardous jobs (Art. 24)',
      ],
      icon: Icons.shield_outlined,
    ),
    FundamentalRight(
      number: '04',
      title: 'Right to Freedom of Religion',
      articles: 'Articles 25–28',
      shortDescription:
          'Ensures freedom of conscience and the right to freely profess, '
          'practice, and propagate any religion peacefully.',
      keyPoints: [
        'Freedom of conscience and religious practice (Art. 25)',
        'Freedom to manage religious affairs (Art. 26)',
        'No compulsory taxes for promoting a religion (Art. 27)',
        'Freedom regarding religious instruction in schools (Art. 28)',
      ],
      icon: Icons.volunteer_activism_outlined,
    ),
    FundamentalRight(
      number: '05',
      title: 'Cultural & Educational Rights',
      articles: 'Articles 29–30',
      shortDescription:
          'Safeguards the distinct language, script, and culture of citizens '
          'and lets minorities establish educational institutions.',
      keyPoints: [
        'Protection of language, script, and cultural heritage (Art. 29)',
        'Right of minorities to establish and administer institutions (Art. 30)',
      ],
      icon: Icons.school_outlined,
    ),
    FundamentalRight(
      number: '06',
      title: 'Right to Constitutional Remedies',
      articles: 'Article 32',
      shortDescription:
          'Empowers citizens to directly approach the Supreme Court or High '
          'Courts to protect and enforce their fundamental rights.',
      keyPoints: [
        'Direct right to move the Supreme Court for enforcement (Art. 32)',
        'Courts can issue writs such as Habeas Corpus and Mandamus',
        'Known as the heart and soul of the Constitution',
      ],
      icon: Icons.gavel_rounded,
    ),
  ];
}
