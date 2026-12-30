import 'package:material_ui/material_ui.dart';

class DailyLearningItem {
  const DailyLearningItem({
    required this.category,
    required this.title,
    required this.summary,
    required this.articleRef,
    required this.takeaway,
    required this.icon,
  });

  final String category;
  final String title;
  final String summary;
  final String articleRef;
  final String takeaway;
  final IconData icon;
}

abstract final class DailyLearningData {
  static const List<DailyLearningItem> all = [
    DailyLearningItem(
      category: 'Equality',
      title: 'Equality Before the Law',
      summary:
          'Every person in India—regardless of wealth, status, or background—is '
          'governed by the same laws and entitled to equal legal protection.',
      articleRef: 'Article 14',
      takeaway: 'No one is above the law.',
      icon: Icons.balance_rounded,
    ),
    DailyLearningItem(
      category: 'Freedom',
      title: 'Right to Education (6–14 Years)',
      summary:
          'Free and compulsory elementary education is a fundamental right for '
          'every child aged 6 to 14 years, introduced by the 86th Amendment.',
      articleRef: 'Article 21A',
      takeaway: 'Every child has the constitutional right to attend school.',
      icon: Icons.school_outlined,
    ),
    DailyLearningItem(
      category: 'Remedies',
      title: 'Heart & Soul of the Constitution',
      summary:
          'Article 32 lets citizens move the Supreme Court directly whenever '
          'their fundamental rights are violated. Dr. B. R. Ambedkar called it '
          'the heart and soul of the Constitution.',
      articleRef: 'Article 32',
      takeaway: 'Rights matter most when courts can enforce them.',
      icon: Icons.gavel_rounded,
    ),
    DailyLearningItem(
      category: 'Exploitation',
      title: 'Ban on Child Labour',
      summary:
          'Children below the age of 14 cannot be employed in factories, mines, '
          'or any hazardous occupation that threatens their safety or health.',
      articleRef: 'Article 24',
      takeaway: 'Report hazardous child labour confidentially to Childline 1098.',
      icon: Icons.child_care_outlined,
    ),
    DailyLearningItem(
      category: 'Freedom',
      title: 'Freedom of Speech & Expression',
      summary:
          'Citizens can express opinions through speech, writing, art, or '
          'peaceful media, subject to reasonable restrictions for public order '
          'and decency.',
      articleRef: 'Article 19(1)(a)',
      takeaway: 'Free expression thrives best when used responsibly.',
      icon: Icons.record_voice_over_outlined,
    ),
    DailyLearningItem(
      category: 'Writ',
      title: 'Habeas Corpus Protects Liberty',
      summary:
          'Meaning "produce the body," this writ orders authorities to bring a '
          'detained person before a court to verify that their detention is '
          'lawful.',
      articleRef: 'Art. 32 / 226',
      takeaway: 'Secret or unlawful detention can be challenged immediately.',
      icon: Icons.lock_open_rounded,
    ),
    DailyLearningItem(
      category: 'Equality',
      title: 'Untouchability Is Abolished',
      summary:
          'Practicing untouchability in any form is completely banned and is a '
          'punishable offence under Indian law.',
      articleRef: 'Article 17',
      takeaway: 'Human dignity is protected for every citizen without exception.',
      icon: Icons.handshake_outlined,
    ),
    DailyLearningItem(
      category: 'Duty',
      title: 'Protect the Natural Environment',
      summary:
          'Every citizen has a duty to protect forests, lakes, rivers, and '
          'wildlife, and to show compassion for living creatures.',
      articleRef: 'Article 51A(g)',
      takeaway: 'Small daily habits like saving water keep India greener.',
      icon: Icons.eco_outlined,
    ),
    DailyLearningItem(
      category: 'Religion',
      title: 'No Tax for Any Specific Religion',
      summary:
          'The government cannot force citizens to pay taxes intended to '
          'promote or maintain any particular religion, upholding secularism.',
      articleRef: 'Article 27',
      takeaway: 'Public tax funds must serve all citizens equally.',
      icon: Icons.receipt_long_outlined,
    ),
    DailyLearningItem(
      category: 'Freedom',
      title: '24-Hour Magistrate Rule',
      summary:
          'An arrested person must be informed of the reason for arrest, allowed '
          'to consult a lawyer, and produced before a magistrate within 24 '
          'hours.',
      articleRef: 'Article 22',
      takeaway: 'Legal safeguards apply immediately during any arrest.',
      icon: Icons.local_police_outlined,
    ),
    DailyLearningItem(
      category: 'Cultural & Ed.',
      title: 'Preserving Languages & Culture',
      summary:
          'Any community with a distinct language, script, or culture has the '
          'fundamental right to conserve and pass it on.',
      articleRef: 'Article 29',
      takeaway: 'India’s cultural diversity is constitutionally protected.',
      icon: Icons.translate_rounded,
    ),
    DailyLearningItem(
      category: 'Exploitation',
      title: 'Forced Labour Is Illegal',
      summary:
          'Human trafficking, unpaid work (begar), and bonded labour are '
          'strictly prohibited and punishable offences.',
      articleRef: 'Article 23',
      takeaway: 'Every worker has the right to fair wages and freedom.',
      icon: Icons.shield_outlined,
    ),
    DailyLearningItem(
      category: 'General',
      title: 'Unfair Laws Can Be Struck Down',
      summary:
          'Article 13 declares that any law inconsistent with fundamental '
          'rights is void, empowering courts to protect citizens through '
          'judicial review.',
      articleRef: 'Article 13',
      takeaway: 'Fundamental rights limit the power of unfair laws.',
      icon: Icons.policy_outlined,
    ),
    DailyLearningItem(
      category: 'Duty',
      title: 'Develop Scientific Temper',
      summary:
          'Citizens are encouraged to cultivate curiosity, logical inquiry, '
          'humanism, and a spirit of learning and reform.',
      articleRef: 'Article 51A(h)',
      takeaway: 'Always verify facts before sharing information.',
      icon: Icons.science_outlined,
    ),
  ];

  static int dayOfYear(DateTime date) {
    final start = DateTime(date.year, 1, 1);
    return date.difference(start).inDays;
  }

  static int indexForDate(DateTime date) {
    return dayOfYear(date) % all.length;
  }

  static DailyLearningItem forDate(DateTime date) {
    return all[indexForDate(date)];
  }
}
