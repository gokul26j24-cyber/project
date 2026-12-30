import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/rounded_card.dart';
import '../../../../shared/widgets/section_header.dart';
import '../widgets/activity_tile.dart';
import '../widgets/quick_action_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _showComingSoon(String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label selected'),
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
      _DashboardTab(onAction: _showComingSoon),
      const _PlaceholderTab(
        icon: Icons.explore_outlined,
        title: 'Explore',
        description: 'Discover new content, tools, and featured updates.',
      ),
      const _PlaceholderTab(
        icon: Icons.bookmark_border_rounded,
        title: 'Saved',
        description: 'Quickly access your bookmarked items and favorites.',
      ),
      const _PlaceholderTab(
        icon: Icons.person_outline_rounded,
        title: 'Profile',
        description: 'Manage your account details and app preferences.',
      ),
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

class _DashboardTab extends StatelessWidget {
  const _DashboardTab({required this.onAction});

  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top header
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppConstants.appName,
                      style: textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Clean, simple, and ready to explore',
                      style: textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              RoundedCard(
                padding: const EdgeInsets.all(10),
                borderRadius: 14,
                onTap: () => onAction('Notifications'),
                child: const Icon(
                  Icons.notifications_none_rounded,
                  size: 22,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Search bar
          TextField(
            decoration: const InputDecoration(
              hintText: 'Search anything in Freedia...',
              prefixIcon: Icon(Icons.search_rounded, size: 22),
            ),
            textInputAction: TextInputAction.search,
            onSubmitted: (value) {
              if (value.trim().isNotEmpty) {
                onAction('Search: ${value.trim()}');
              }
            },
          ),
          const SizedBox(height: 20),

          // Featured welcome banner card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryLight],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.auto_awesome_rounded,
                        size: 14,
                        color: AppColors.surface,
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Welcome',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.surface,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Welcome to Freedia',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.surface,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Start organizing your ideas, exploring updates, and keeping everything in one place.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.45,
                    color: AppColors.surface.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  onPressed: () => onAction('Get Started'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.surface,
                    foregroundColor: AppColors.primary,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: const Text('Get Started'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),

          // Quick Actions section
          SectionHeader(
            title: 'Quick Actions',
            actionLabel: 'See all',
            onActionTap: () => onAction('All quick actions'),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: QuickActionCard(
                  icon: Icons.explore_outlined,
                  title: 'Discover',
                  subtitle: 'Browse new items',
                  onTap: () => onAction('Discover'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: QuickActionCard(
                  icon: Icons.add_circle_outline_rounded,
                  title: 'Create',
                  subtitle: 'Add something new',
                  onTap: () => onAction('Create'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: QuickActionCard(
                  icon: Icons.bookmark_border_rounded,
                  title: 'Saved',
                  subtitle: 'Your favorites',
                  onTap: () => onAction('Saved'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: QuickActionCard(
                  icon: Icons.settings_outlined,
                  title: 'Settings',
                  subtitle: 'App preferences',
                  onTap: () => onAction('Settings'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 26),

          // Recent Activity section
          SectionHeader(
            title: 'Recent Activity',
            actionLabel: 'View all',
            onActionTap: () => onAction('All activity'),
          ),
          const SizedBox(height: 12),
          ActivityTile(
            icon: Icons.rocket_launch_outlined,
            title: 'Project initialized',
            subtitle: 'Freedia is configured for Android',
            trailingText: 'Today',
            onTap: () => onAction('Project initialized'),
          ),
          const SizedBox(height: 10),
          ActivityTile(
            icon: Icons.palette_outlined,
            title: 'Modern UI theme applied',
            subtitle: 'Blue, white, and light grey palette',
            trailingText: 'Now',
            onTap: () => onAction('Modern UI theme applied'),
          ),
          const SizedBox(height: 10),
          ActivityTile(
            icon: Icons.folder_outlined,
            title: 'Clean folder structure ready',
            subtitle: 'Feature-first architecture under lib/',
            trailingText: 'Done',
            onTap: () => onAction('Clean folder structure ready'),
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
