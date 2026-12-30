import 'package:material_ui/material_ui.dart';

import '../../../app/routes/app_routes.dart';
import '../../articles/data/constitutional_articles_data.dart';
import '../../duties/data/fundamental_duties_data.dart';
import '../../rights/data/constitutional_remedies_data.dart';
import '../../rights/data/cultural_educational_data.dart';
import '../../rights/data/fundamental_rights_data.dart';
import '../../rights/data/right_against_exploitation_data.dart';
import '../../rights/data/right_to_equality_data.dart';
import '../../rights/data/right_to_freedom_data.dart';
import '../../rights/data/right_to_religion_data.dart';

enum SearchResultType {
  right('Right'),
  duty('Duty'),
  article('Article'),
  definition('Definition');

  const SearchResultType(this.label);
  final String label;
}

class SearchResultItem {
  const SearchResultItem({
    required this.type,
    required this.title,
    required this.badge,
    required this.snippet,
    required this.route,
    required this.icon,
    this.keywords = '',
  });

  final SearchResultType type;
  final String title;
  final String badge;
  final String snippet;
  final String route;
  final IconData icon;
  final String keywords;

  bool matches(String lowerQuery) {
    return title.toLowerCase().contains(lowerQuery) ||
        badge.toLowerCase().contains(lowerQuery) ||
        snippet.toLowerCase().contains(lowerQuery) ||
        keywords.toLowerCase().contains(lowerQuery) ||
        type.label.toLowerCase().contains(lowerQuery);
  }
}

abstract final class SearchIndex {
  static const List<String> suggestions = [
    'Equality',
    'Child labour',
    'Article 21',
    'Habeas Corpus',
    'Environment',
    '51A',
  ];

  static String _routeForRightNumber(String number) => switch (number) {
        '01' => AppRoutes.rightToEquality,
        '02' => AppRoutes.rightToFreedom,
        '03' => AppRoutes.rightAgainstExploitation,
        '04' => AppRoutes.rightToReligion,
        '05' => AppRoutes.culturalEducational,
        '06' => AppRoutes.constitutionalRemedies,
        _ => AppRoutes.rightsDashboard,
      };

  static final List<SearchResultItem> _items = [
    // Fundamental Rights (6)
    ...FundamentalRightsData.all.map(
      (r) => SearchResultItem(
        type: SearchResultType.right,
        title: r.title,
        badge: r.articles,
        snippet: r.shortDescription,
        route: _routeForRightNumber(r.number),
        icon: r.icon,
        keywords: r.keyPoints.join(' '),
      ),
    ),

    // Fundamental Duties (11)
    ...FundamentalDutiesData.all.map(
      (d) => SearchResultItem(
        type: SearchResultType.duty,
        title: d.title,
        badge: d.code,
        snippet: d.explanation,
        route: AppRoutes.fundamentalDuties,
        icon: d.icon,
        keywords: 'fundamental duty 51A ${d.example}',
      ),
    ),

    // Constitutional Articles 12–35 (25)
    ...ConstitutionalArticlesData.all.map(
      (a) => SearchResultItem(
        type: SearchResultType.article,
        title: a.title,
        badge: a.code,
        snippet: a.shortExplanation,
        route: AppRoutes.articles,
        icon: Icons.menu_book_outlined,
        keywords: '${a.category} constitution article',
      ),
    ),

    // Detailed Definitions — Articles 14–32
    ...RightToEqualityData.articles.map(
      (l) => SearchResultItem(
        type: SearchResultType.definition,
        title: l.title,
        badge: l.articleCode,
        snippet: l.simpleDefinition,
        route: AppRoutes.rightToEquality,
        icon: l.icon,
        keywords: 'definition equality ${l.keyTakeaway}',
      ),
    ),
    ...RightToFreedomData.articles.map(
      (l) => SearchResultItem(
        type: SearchResultType.definition,
        title: l.title,
        badge: l.articleCode,
        snippet: l.simpleDefinition,
        route: AppRoutes.rightToFreedom,
        icon: l.icon,
        keywords: 'definition freedom ${l.keyTakeaway}',
      ),
    ),
    ...RightAgainstExploitationData.articles.map(
      (l) => SearchResultItem(
        type: SearchResultType.definition,
        title: l.title,
        badge: l.articleCode,
        snippet: l.simpleDefinition,
        route: AppRoutes.rightAgainstExploitation,
        icon: l.icon,
        keywords: 'definition exploitation trafficking labour ${l.keyTakeaway}',
      ),
    ),
    ...RightToReligionData.articles.map(
      (l) => SearchResultItem(
        type: SearchResultType.definition,
        title: l.title,
        badge: l.articleCode,
        snippet: l.simpleDefinition,
        route: AppRoutes.rightToReligion,
        icon: l.icon,
        keywords: 'definition religion secular ${l.keyTakeaway}',
      ),
    ),
    ...CulturalEducationalData.articles.map(
      (l) => SearchResultItem(
        type: SearchResultType.definition,
        title: l.title,
        badge: l.articleCode,
        snippet: l.simpleDefinition,
        route: AppRoutes.culturalEducational,
        icon: l.icon,
        keywords: 'definition culture language minority ${l.keyTakeaway}',
      ),
    ),
    SearchResultItem(
      type: SearchResultType.definition,
      title: ConstitutionalRemediesData.article32.title,
      badge: ConstitutionalRemediesData.article32.articleCode,
      snippet: ConstitutionalRemediesData.article32.simpleDefinition,
      route: AppRoutes.constitutionalRemedies,
      icon: ConstitutionalRemediesData.article32.icon,
      keywords:
          'definition remedies courts writs ${ConstitutionalRemediesData.article32.keyTakeaway}',
    ),

    // Constitutional Writs definitions (5)
    ...ConstitutionalRemediesData.writs.map(
      (w) => SearchResultItem(
        type: SearchResultType.definition,
        title: '${w.name} (${w.meaning})',
        badge: 'Writ • Art. 32',
        snippet: w.explanation,
        route: AppRoutes.constitutionalRemedies,
        icon: w.icon,
        keywords: 'writ constitutional remedy court ${w.example}',
      ),
    ),
  ];

  static List<SearchResultItem> get all => _items;

  static List<SearchResultItem> search(
    String query, {
    SearchResultType? typeFilter,
  }) {
    final trimmed = query.trim().toLowerCase();
    return _items.where((item) {
      if (typeFilter != null && item.type != typeFilter) return false;
      if (trimmed.isEmpty) return true;
      return item.matches(trimmed);
    }).toList();
  }
}
