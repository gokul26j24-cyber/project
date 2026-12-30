import 'package:material_ui/material_ui.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/rounded_card.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import '../../../rights/presentation/screens/fundamental_rights_dashboard.dart';
import '../../../saved/presentation/screens/saved_items_screen.dart';
import '../../data/home_sample_data.dart';
import '../widgets/daily_fact_card.dart';
import '../widgets/quick_nav_tile.dart';
import '../widgets/rights_category_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _showFeedback(String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(label),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: AppColors.primaryDark,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _DashboardTab(
        onAction: _showFeedback,
        onOpenRightsDashboard: () {
          Navigator.of(context).pushNamed(AppRoutes.rightsDashboard);
        },
      ),
      const FundamentalRightsDashboard(embedded: true),
      const SavedItemsScreen(embedded: true),
      const ProfileScreen(embedded: true),
    ];

    return Scaffold(
      body: SafeArea(child: pages[_selectedIndex]),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.border, width: 1),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore_rounded),
              label: 'Explore',
            ),
            NavigationDestination(
              icon: Icon(Icons.bookmark_border_rounded),
              selectedIcon: Icon(Icons.bookmark_rounded),
              label: 'Saved',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardTab extends StatefulWidget {
  const _DashboardTab({
    required this.onAction,
    required this.onOpenRightsDashboard,
  });

  final ValueChanged<String> onAction;
  final VoidCallback onOpenRightsDashboard;

  @override
  State<_DashboardTab> createState() => _DashboardTabState();
}

class _DashboardTabState extends State<_DashboardTab> {
  int _factIndex = 0;

  void _nextFact() {
    setState(() {
      _factIndex = (_factIndex + 1) % HomeSampleData.dailyFacts.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    const filteredRights = HomeSampleData.fundamentalRights;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome message header
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome to ${AppConstants.appName}',
                      style: textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      AppConstants.tagline,
                      style: textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              RoundedCard(
                padding: const EdgeInsets.all(10),
                borderRadius: 14,
                onTap: () => widget.onAction('Notifications opened'),
                child: const Icon(
                  Icons.notifications_none_rounded,
                  size: 22,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          RoundedCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                const Icon(
                  Icons.cloud_off_outlined,
                  size: 22,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Available offline', style: textTheme.titleSmall),
                      const SizedBox(height: 2),
                      Text(
                        'Rights, duties, and articles are included in the app.',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Global search bar trigger
          RoundedCard(
            onTap: () => Navigator.of(context).pushNamed(AppRoutes.search),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            borderRadius: 16,
            child: Row(
              children: [
                const Icon(
                  Icons.search_rounded,
                  size: 22,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Search rights, duties, articles, or definitions...',
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.textMuted,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Daily Facts card (tap to open full Daily Learning page)
          GestureDetector(
            onTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.dailyLearning),
            child: DailyFactCard(
              fact: HomeSampleData.dailyFacts[_factIndex],
              index: _factIndex,
              total: HomeSampleData.dailyFacts.length,
              onNext: _nextFact,
            ),
          ),
          const SizedBox(height: 26),

          // Fundamental Rights categories
          SectionHeader(
            title: 'Fundamental Rights',
            actionLabel: 'See all',
            onActionTap: widget.onOpenRightsDashboard,
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredRights.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: 152,
            ),
            itemBuilder: (context, index) {
              final category = filteredRights[index];
              return RightsCategoryCard(
                category: category,
                onTap: () {
                  if (category.title == 'Right to Equality') {
                    Navigator.of(context).pushNamed(AppRoutes.rightToEquality);
                  } else if (category.title == 'Right to Freedom') {
                    Navigator.of(context).pushNamed(AppRoutes.rightToFreedom);
                  } else if (category.title == 'Against Exploitation') {
                    Navigator.of(context)
                        .pushNamed(AppRoutes.rightAgainstExploitation);
                  } else if (category.title == 'Freedom of Religion') {
                    Navigator.of(context).pushNamed(AppRoutes.rightToReligion);
                  } else if (category.title == 'Cultural & Educational') {
                    Navigator.of(context)
                        .pushNamed(AppRoutes.culturalEducational);
                  } else if (category.title == 'Constitutional Remedies') {
                    Navigator.of(context)
                        .pushNamed(AppRoutes.constitutionalRemedies);
                  } else {
                    widget.onAction(
                      '${category.title} (${category.articles})',
                    );
                  }
                },
              );
            },
          ),
          const SizedBox(height: 26),

          // Quick Navigation options
          SectionHeader(
            title: 'Quick Navigation',
            actionLabel: 'More',
            onActionTap: () => widget.onAction('More navigation options'),
          ),
          const SizedBox(height: 12),
          ...HomeSampleData.quickNavOptions.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: QuickNavTile(
                item: item,
                onTap: () {
                  if (item.title == 'Fundamental Duties') {
                    Navigator.of(context)
                        .pushNamed(AppRoutes.fundamentalDuties);
                  } else if (item.title == 'All Articles') {
                    Navigator.of(context).pushNamed(AppRoutes.articles);
                  } else if (item.title == 'Quiz & Learn') {
                    Navigator.of(context).pushNamed(AppRoutes.quiz);
                  } else if (item.title == 'Saved Rights') {
                    Navigator.of(context).pushNamed(AppRoutes.savedItems);
                  } else {
                    widget.onAction('Opening ${item.title}');
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaceholderTab extends StatelessWidget {
  const _PlaceholderTab({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: RoundedCard(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.primarySurface,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  icon,
                  size: 30,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 18),
              Text(title, style: textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text(
                description,
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
