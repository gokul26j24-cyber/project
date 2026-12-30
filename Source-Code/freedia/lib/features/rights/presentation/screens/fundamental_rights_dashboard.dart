import 'package:material_ui/material_ui.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../data/fundamental_rights_data.dart';
import '../widgets/fundamental_right_detail_card.dart';

class FundamentalRightsDashboard extends StatelessWidget {
  const FundamentalRightsDashboard({
    super.key,
    this.embedded = false,
  });

  /// When true, renders without its own Scaffold/AppBar so it can be embedded
  /// directly inside a bottom navigation tab.
  final bool embedded;

  void _showDetails(BuildContext context, FundamentalRight right) {
    final textTheme = Theme.of(context).textTheme;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 14, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.primarySurface,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        right.icon,
                        color: AppColors.primary,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(right.title, style: textTheme.headlineSmall),
                          const SizedBox(height: 2),
                          Text(
                            right.articles,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  right.shortDescription,
                  style: textTheme.bodyLarge?.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),
                Text('Key Protections', style: textTheme.titleMedium),
                const SizedBox(height: 12),
                ...right.keyPoints.map(
                  (point) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 2),
                          child: Icon(
                            Icons.check_circle_rounded,
                            size: 18,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            point,
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.textPrimary,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.of(sheetContext).pop(),
                    child: const Text('Close'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildContent(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: [
        if (embedded) ...[
          Text('Fundamental Rights', style: textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text(
            'Explore all six core rights guaranteed by the Constitution.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
        ],
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primary, AppColors.primaryLight],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '6 Fundamental Rights',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.surface,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Part III • Articles 12–35 of the Constitution',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.surface.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.surface.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.account_balance_outlined,
                  color: AppColors.surface,
                  size: 24,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        ...FundamentalRightsData.all.map(
          (right) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: FundamentalRightDetailCard(
              right: right,
              onTap: () {
                if (right.number == '01') {
                  Navigator.of(context).pushNamed(AppRoutes.rightToEquality);
                } else if (right.number == '02') {
                  Navigator.of(context).pushNamed(AppRoutes.rightToFreedom);
                } else if (right.number == '03') {
                  Navigator.of(context)
                      .pushNamed(AppRoutes.rightAgainstExploitation);
                } else if (right.number == '04') {
                  Navigator.of(context).pushNamed(AppRoutes.rightToReligion);
                } else if (right.number == '05') {
                  Navigator.of(context)
                      .pushNamed(AppRoutes.culturalEducational);
                } else if (right.number == '06') {
                  Navigator.of(context)
                      .pushNamed(AppRoutes.constitutionalRemedies);
                } else {
                  _showDetails(context, right);
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (embedded) {
      return _buildContent(context);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fundamental Rights'),
      ),
      body: SafeArea(child: _buildContent(context)),
    );
  }
}
