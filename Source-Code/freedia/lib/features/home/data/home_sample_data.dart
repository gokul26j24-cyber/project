import 'package:material_ui/material_ui.dart';

class RightCategory {
  const RightCategory({
    required this.title,
    required this.articles,
    required this.summary,
    required this.icon,
  });

  final String title;
  final String articles;
  final String summary;
  final IconData icon;
}

class DailyFact {
  const DailyFact({
    required this.title,
    required this.description,
    required this.reference,
  });

  final String title;
  final String description;
  final String reference;
}

class QuickNavItem {
  const QuickNavItem({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;
}

abstract final class HomeSampleData {
  static const List<RightCategory> fundamentalRights = [
    RightCategory(
      title: 'Right to Equality',
      articles: 'Art. 14–18',
      summary: 'Equal protection under law and freedom from discrimination.',
      icon: Icons.balance_rounded,
    ),
    RightCategory(
      title: 'Right to Freedom',
      articles: 'Art. 19–22',
      summary: 'Freedom of speech, movement, assembly, and personal liberty.',
      icon: Icons.record_voice_over_outlined,
    ),
    RightCategory(
      title: 'Against Exploitation',
      articles: 'Art. 23–24',
      summary: 'Prohibits forced labor, trafficking, and child employment.',
      icon: Icons.shield_outlined,
    ),
    RightCategory(
      title: 'Freedom of Religion',
      articles: 'Art. 25–28',
      summary: 'Freedom of conscience and the right to practice any faith.',
      icon: Icons.volunteer_activism_outlined,
    ),
    RightCategory(
      title: 'Cultural & Educational',
      articles: 'Art. 29–30',
      summary: 'Protects language, culture, and minority educational rights.',
      icon: Icons.school_outlined,
    ),
    RightCategory(
      title: 'Constitutional Remedies',
      articles: 'Art. 32',
      summary: 'Right to approach courts to enforce fundamental rights.',
      icon: Icons.gavel_rounded,
    ),
  ];

  static const List<DailyFact> dailyFacts = [
    DailyFact(
      title: 'Right to Equality Before Law',
      description:
          'Everyone is equal before the law and entitled to equal protection, '
          'regardless of background or status.',
      reference: 'Article 14',
    ),
    DailyFact(
      title: 'Freedom of Speech & Expression',
      description:
          'Citizens have the right to express opinions freely, subject to '
          'reasonable restrictions defined by law.',
      reference: 'Article 19(1)(a)',
    ),
    DailyFact(
      title: 'Protection of Life & Liberty',
      description:
          'No person can be deprived of life or personal liberty except '
          'according to procedure established by law.',
      reference: 'Article 21',
    ),
    DailyFact(
      title: 'Heart & Soul of the Constitution',
      description:
          'Article 32 lets citizens directly move the Supreme Court to '
          'protect and enforce their fundamental rights.',
      reference: 'Article 32',
    ),
  ];

  static const List<QuickNavItem> quickNavOptions = [
    QuickNavItem(
      title: 'Fundamental Duties',
      subtitle: 'All 11 duties under Article 51A',
      icon: Icons.task_alt_rounded,
    ),
    QuickNavItem(
      title: 'All Articles',
      subtitle: 'Browse simplified legal articles',
      icon: Icons.menu_book_outlined,
    ),
    QuickNavItem(
      title: 'Legal Help',
      subtitle: 'Helplines & emergency contacts',
      icon: Icons.support_agent_outlined,
    ),
    QuickNavItem(
      title: 'Saved Rights',
      subtitle: 'Quickly open bookmarked guides',
      icon: Icons.bookmark_border_rounded,
    ),
  ];
}
