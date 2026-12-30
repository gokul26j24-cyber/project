import 'package:material_ui/material_ui.dart';

class FundamentalDuty {
  const FundamentalDuty({
    required this.code,
    required this.title,
    required this.explanation,
    required this.example,
    required this.icon,
  });

  final String code;
  final String title;
  final String explanation;
  final String example;
  final IconData icon;
}

abstract final class FundamentalDutiesData {
  static const List<FundamentalDuty> all = [
    FundamentalDuty(
      code: '51A(a)',
      title: 'Respect the Constitution, Flag & Anthem',
      explanation:
          'Follow the Constitution and respect its ideals, institutions, the '
          'National Flag, and the National Anthem.',
      example:
          'Standing respectfully during the National Anthem at a school '
          'assembly or public event.',
      icon: Icons.flag_outlined,
    ),
    FundamentalDuty(
      code: '51A(b)',
      title: 'Cherish Freedom Struggle Ideals',
      explanation:
          'Remember and follow the noble values that inspired India’s '
          'freedom struggle, such as truth, non-violence, and equality.',
      example:
          'Practicing peaceful dialogue to resolve disagreements instead of '
          'anger or conflict.',
      icon: Icons.auto_awesome_outlined,
    ),
    FundamentalDuty(
      code: '51A(c)',
      title: 'Uphold Unity & Integrity',
      explanation:
          'Protect the sovereignty, unity, and territorial integrity of India.',
      example:
          'Supporting national harmony and refusing to spread divisive '
          'rumors or misinformation.',
      icon: Icons.public_outlined,
    ),
    FundamentalDuty(
      code: '51A(d)',
      title: 'Defend the Country & Serve',
      explanation:
          'Be ready to defend the nation and offer national service whenever '
          'called upon.',
      example:
          'Volunteering during floods, earthquakes, or public emergencies to '
          'help fellow citizens.',
      icon: Icons.shield_outlined,
    ),
    FundamentalDuty(
      code: '51A(e)',
      title: 'Promote Harmony & Respect Women',
      explanation:
          'Encourage brotherhood across religions, languages, and regions, '
          'and give up practices that harm the dignity of women.',
      example:
          'Treating classmates and coworkers equally regardless of gender, '
          'language, or background.',
      icon: Icons.handshake_outlined,
    ),
    FundamentalDuty(
      code: '51A(f)',
      title: 'Preserve Rich Cultural Heritage',
      explanation:
          'Value and protect India’s diverse traditions, monuments, art, and '
          'composite culture.',
      example:
          'Avoiding littering or writing on historic monuments while visiting '
          'heritage sites.',
      icon: Icons.account_balance_outlined,
    ),
    FundamentalDuty(
      code: '51A(g)',
      title: 'Protect the Natural Environment',
      explanation:
          'Care for forests, lakes, rivers, and wildlife, and show compassion '
          'towards all living creatures.',
      example:
          'Saving water, reducing plastic waste, planting trees, and being '
          'kind to stray animals.',
      icon: Icons.eco_outlined,
    ),
    FundamentalDuty(
      code: '51A(h)',
      title: 'Develop Scientific Temper',
      explanation:
          'Encourage curiosity, logical thinking, humanism, and the spirit '
          'of learning and reform.',
      example:
          'Checking facts from reliable sources before believing or sharing '
          'unverified claims.',
      icon: Icons.science_outlined,
    ),
    FundamentalDuty(
      code: '51A(i)',
      title: 'Safeguard Public Property',
      explanation:
          'Protect public property like buses, trains, parks, and schools, '
          'and stay away from violence.',
      example:
          'Keeping public transport clean and never damaging street lights '
          'or park benches during protests.',
      icon: Icons.domain_verification_outlined,
    ),
    FundamentalDuty(
      code: '51A(j)',
      title: 'Strive Towards Excellence',
      explanation:
          'Always try to do your best in personal and group activities so '
          'the nation keeps progressing.',
      example:
          'Studying honestly, working with dedication, and helping your team '
          'deliver quality results.',
      icon: Icons.trending_up_rounded,
    ),
    FundamentalDuty(
      code: '51A(k)',
      title: 'Support Children’s Education',
      explanation:
          'Parents and guardians must provide opportunities for education to '
          'their children between the ages of 6 and 14 years.',
      example:
          'Ensuring every child in the family attends school regularly '
          'instead of skipping education for work.',
      icon: Icons.school_outlined,
    ),
  ];
}
