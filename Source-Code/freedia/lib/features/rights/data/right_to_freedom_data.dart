import 'package:material_ui/material_ui.dart';

import 'right_to_equality_data.dart';

abstract final class RightToFreedomData {
  static const List<ArticleLesson> articles = [
    ArticleLesson(
      articleCode: 'Article 19',
      title: 'Six Fundamental Freedoms',
      simpleDefinition:
          'Grants citizens six core freedoms: speech and expression, peaceful '
          'assembly without arms, forming associations, moving freely across '
          'India, settling anywhere in the country, and choosing any legal '
          'profession. Reasonable restrictions apply for safety and order.',
      realLifeExamples: [
        'You can share your opinion on a public issue, join a peaceful '
            'community rally, or start a local youth club.',
        'A student from one state can move to another city to study, live '
            'there, and start a business or take up any job.',
      ],
      keyTakeaway:
          'Freedom to speak, gather peacefully, move, live, and work responsibly.',
      icon: Icons.record_voice_over_outlined,
    ),
    ArticleLesson(
      articleCode: 'Article 20',
      title: 'Protection Against Unfair Conviction',
      simpleDefinition:
          'Protects anyone accused of a crime from unfair punishment. You '
          'cannot be punished under a law that did not exist when the act '
          'happened, punished twice for the same offence, or forced to be a '
          'witness against yourself.',
      realLifeExamples: [
        'If a new rule bans something today, you cannot be punished for '
            'doing it last month when it was still legal.',
        'If a court has already tried and punished a person for an offence, '
            'they cannot be tried again for the exact same offence.',
      ],
      keyTakeaway:
          'Fair criminal justice: no retroactive laws, no double punishment, no forced confession.',
      icon: Icons.gpp_good_outlined,
    ),
    ArticleLesson(
      articleCode: 'Article 21',
      title: 'Right to Life & Personal Liberty',
      simpleDefinition:
          'No person can be deprived of life or personal liberty except by a '
          'fair legal procedure. Courts have expanded this to include living '
          'with dignity, privacy, clean air, and free education for children '
          'aged 6–14 (Article 21A).',
      realLifeExamples: [
        'Every child between 6 and 14 years old has the right to free and '
            'compulsory elementary education in a nearby school.',
        'Your personal dignity, privacy, and access to emergency medical '
            'care are protected as essential parts of the right to life.',
      ],
      keyTakeaway:
          'Life with dignity, liberty, privacy, and education are core rights.',
      icon: Icons.favorite_outline_rounded,
    ),
    ArticleLesson(
      articleCode: 'Article 22',
      title: 'Protection Against Arbitrary Arrest',
      simpleDefinition:
          'Gives clear safeguards if someone is arrested: the right to know '
          'why they are being arrested, the right to consult a lawyer of their '
          'choice, and the right to be brought before a magistrate within '
          '24 hours of arrest.',
      realLifeExamples: [
        'If police arrest a person, they must inform them of the reason '
            'and allow them to contact family and a legal representative.',
        'An arrested individual must be presented before a magistrate within '
            '24 hours (excluding travel time) so detention stays lawful.',
      ],
      keyTakeaway:
          'Even during arrest, you have the right to reasons, a lawyer, and a judge within 24 hours.',
      icon: Icons.lock_open_rounded,
    ),
  ];
}
