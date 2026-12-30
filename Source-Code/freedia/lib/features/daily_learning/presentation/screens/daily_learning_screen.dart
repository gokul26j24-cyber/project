import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/services/bookmark_service.dart';
import '../../../../shared/widgets/bookmark_button.dart';
import '../../../../shared/widgets/rounded_card.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../data/daily_learning_data.dart';

class DailyLearningScreen extends StatefulWidget {
  const DailyLearningScreen({
    super.key,
    this.date,
  });

  final DateTime? date;

  @override
  State<DailyLearningScreen> createState() => _DailyLearningScreenState();
}

class _DailyLearningScreenState extends State<DailyLearningScreen> {
  late int _todayIndex;
  late int _selectedIndex;
  final Set<int> _learnedIndices = {};

  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  @override
  void initState() {
    super.initState();
    final now = widget.date ?? DateTime.now();
    _todayIndex = DailyLearningData.indexForDate(now);
    _selectedIndex = _todayIndex;
  }

  String _formatDate(DateTime date) {
    return '${date.day} ${_months[date.month - 1]} ${date.year}';
  }

  void _toggleLearned(int index) {
    setState(() {
      if (_learnedIndices.contains(index)) {
        _learnedIndices.remove(index);
      } else {
        _learnedIndices.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final date = widget.date ?? DateTime.now();
    final activeItem = DailyLearningData.all[_selectedIndex];
    final isToday = _selectedIndex == _todayIndex;
    final isLearned = _learnedIndices.contains(_selectedIndex);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Learning'),
        actions: [
          BookmarkButton(
            item: SavedItem(
              id: 'daily_${activeItem.articleRef}',
              type: SavedItemType.info,
              title: activeItem.title,
              badge: activeItem.articleRef,
              summary: activeItem.summary,
              route: '/daily-learning',
              icon: activeItem.icon,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            // Featured daily concept card
            Container(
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
                  Row(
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
                        child: Text(
                          isToday
                              ? 'Today • ${_formatDate(date)}'
                              : 'Lesson ${_selectedIndex + 1} • ${activeItem.category}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.surface,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        activeItem.icon,
                        color: AppColors.surface,
                        size: 24,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    activeItem.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.surface,
                      letterSpacing: -0.3,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    activeItem.summary,
                    style: TextStyle(
                      fontSize: 14.5,
                      height: 1.5,
                      color: AppColors.surface.withValues(alpha: 0.94),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surface.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.lightbulb_outline_rounded,
                          color: AppColors.surface,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            activeItem.takeaway,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.surface,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surface.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          activeItem.articleRef,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.surface,
                          ),
                        ),
                      ),
                      const Spacer(),
                      TextButton.icon(
                        onPressed: () => _toggleLearned(_selectedIndex),
                        style: TextButton.styleFrom(
                          backgroundColor: isLearned
                              ? AppColors.successSurface
                              : AppColors.surface,
                          foregroundColor: isLearned
                              ? AppColors.success
                              : AppColors.primary,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: Icon(
                          isLearned
                              ? Icons.check_circle_rounded
                              : Icons.check_circle_outline_rounded,
                          size: 18,
                        ),
                        label: Text(
                          isLearned ? 'Learned' : 'Mark as Learned',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Browse all daily concepts
            SectionHeader(
              title: 'Daily Feed (${DailyLearningData.all.length} Concepts)',
            ),
            const SizedBox(height: 4),
            Text(
              'A new constitutional fact rotates automatically every day.',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),

            ...List.generate(DailyLearningData.all.length, (index) {
              final item = DailyLearningData.all[index];
              final selected = index == _selectedIndex;
              final learned = _learnedIndices.contains(index);

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: RoundedCard(
                  onTap: () => setState(() => _selectedIndex = index),
                  borderColor: selected ? AppColors.primary : AppColors.border,
                  color: selected ? AppColors.primarySurface : AppColors.surface,
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: selected
                              ? AppColors.surface
                              : AppColors.primarySurface,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          item.icon,
                          size: 20,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: textTheme.titleSmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${item.articleRef} • ${item.category}'
                              '${index == _todayIndex ? ' • Today' : ''}',
                              style: textTheme.bodySmall?.copyWith(
                                color: AppColors.textSecondary,
                                fontWeight: index == _todayIndex
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        learned
                            ? Icons.check_circle_rounded
                            : Icons.chevron_right_rounded,
                        size: 20,
                        color: learned ? AppColors.success : AppColors.textMuted,
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
