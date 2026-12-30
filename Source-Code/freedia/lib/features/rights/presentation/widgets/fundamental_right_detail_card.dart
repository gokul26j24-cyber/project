import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/services/bookmark_service.dart';
import '../../../../shared/widgets/bookmark_button.dart';
import '../../../../shared/widgets/rounded_card.dart';
import '../../data/fundamental_rights_data.dart';

class FundamentalRightDetailCard extends StatelessWidget {
  const FundamentalRightDetailCard({
    super.key,
    required this.right,
    this.onTap,
  });

  final FundamentalRight right;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return RoundedCard(
      onTap: onTap,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      right.title,
                      style: textTheme.titleMedium?.copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceMuted,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            right.articles,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Text(
                right.number,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textMuted,
                ),
              ),
              BookmarkButton(
                size: 20,
                item: SavedItem(
                  id: 'right_${right.number}',
                  type: SavedItemType.right,
                  title: right.title,
                  badge: right.articles,
                  summary: right.shortDescription,
                  route: switch (right.number) {
                    '01' => '/rights/equality',
                    '02' => '/rights/freedom',
                    '03' => '/rights/exploitation',
                    '04' => '/rights/religion',
                    '05' => '/rights/cultural-educational',
                    '06' => '/rights/remedies',
                    _ => '/rights-dashboard',
                  },
                  icon: right.icon,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            right.shortDescription,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          const Row(
            children: [
              Text(
                'View key protections',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
              SizedBox(width: 4),
              Icon(
                Icons.arrow_forward_rounded,
                size: 16,
                color: AppColors.primary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
