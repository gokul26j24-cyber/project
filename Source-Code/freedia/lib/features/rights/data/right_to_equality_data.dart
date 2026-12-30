import 'package:material_ui/material_ui.dart';

class ArticleLesson {
  const ArticleLesson({
    required this.articleCode,
    required this.title,
    required this.simpleDefinition,
    required this.realLifeExamples,
    required this.keyTakeaway,
    required this.icon,
  });

  final String articleCode;
  final String title;
  final String simpleDefinition;
  final List<String> realLifeExamples;
  final String keyTakeaway;
  final IconData icon;
}

abstract final class RightToEqualityData {
  static const List<ArticleLesson> articles = [
    ArticleLesson(
      articleCode: 'Article 14',
      title: 'Equality Before Law',
      simpleDefinition:
          'Every person in India—rich or poor, famous or ordinary—is equal '
          'before the law. The law applies in the same way to everyone, and '
          'everyone gets equal protection from the legal system.',
      realLifeExamples: [
        'A traffic rule applies equally to a regular citizen and a wealthy '
            'business owner; both receive the same fine for jumping a red light.',
        'If someone files a court case, judges must decide based on facts '
            'and law rather than a person’s status or influence.',
      ],
      keyTakeaway: 'No one is above the law, and equal people are treated equally.',
      icon: Icons.balance_rounded,
    ),
    ArticleLesson(
      articleCode: 'Article 15',
      title: 'Prohibition of Discrimination',
      simpleDefinition:
          'The government cannot discriminate against any citizen only based '
          'on religion, race, caste, sex, or place of birth. Everyone has equal '
          'access to public spaces.',
      realLifeExamples: [
        'A public park, restaurant, bus, or hotel cannot deny entry to '
            'anyone because of their gender, religion, or birthplace.',
        'The government can still make special laws to support women, '
            'children, and socially disadvantaged communities.',
      ],
      keyTakeaway: 'Equal access to public life without unfair discrimination.',
      icon: Icons.groups_outlined,
    ),
    ArticleLesson(
      articleCode: 'Article 16',
      title: 'Equality of Opportunity in Public Jobs',
      simpleDefinition:
          'All eligible citizens have an equal chance to apply for and get '
          'government jobs. Selection must be fair and free from bias based '
          'on caste, religion, gender, or birthplace.',
      realLifeExamples: [
        'A qualified woman and man applying for the same government banking '
            'or railway exam must be judged using the same criteria.',
        'Public departments publish open recruitment notices so anyone who '
            'meets the qualifications can compete fairly.',
      ],
      keyTakeaway: 'Fair competition and equal opportunity in public employment.',
      icon: Icons.work_outline_rounded,
    ),
    ArticleLesson(
      articleCode: 'Article 17',
      title: 'Abolition of Untouchability',
      simpleDefinition:
          'Untouchability is completely banned in every form. Treating anyone '
          'as inferior or denying them basic dignity because of caste is a '
          'punishable offense under the law.',
      realLifeExamples: [
        'Everyone has the right to drink water from a public well or enter '
            'a public place without being excluded.',
        'If someone forces a person to face social boycott based on caste, '
            'it is a crime that can be reported to the police.',
      ],
      keyTakeaway: 'Human dignity is protected; untouchability is illegal.',
      icon: Icons.handshake_outlined,
    ),
    ArticleLesson(
      articleCode: 'Article 18',
      title: 'Abolition of Titles',
      simpleDefinition:
          'To ensure all citizens stand as equals, the state cannot give out '
          'royal or aristocratic titles like "Sir" or "Maharaja". Only '
          'military and academic honors (like Dr. or Major) are allowed.',
      realLifeExamples: [
        'A doctor can use "Dr." and an army officer can use "Colonel" because '
            'these reflect earned education or service.',
        'National awards like Bharat Ratna or Padma Shri recognize '
            'contribution, but recipients cannot add them as prefixes to their '
            'names.',
      ],
      keyTakeaway: 'No artificial social ranks—merit and service are honored instead.',
      icon: Icons.workspace_premium_outlined,
    ),
  ];
}
