import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../shared/widgets/rounded_card.dart';
import '../../data/real_life_situations_data.dart';
import '../../data/right_to_freedom_data.dart';
import '../widgets/article_lesson_card.dart';
import '../widgets/real_life_situations_section.dart';

class RightToFreedomScreen extends StatefulWidget {
  const RightToFreedomScreen({super.key});

  @override
  State<RightToFreedomScreen> createState() => _RightToFreedomScreenState();
}

class _RightToFreedomScreenState extends State<RightToFreedomScreen> {
  String _selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final filters = [
      'All',
      ...RightToFreedomData.articles.map((a) => a.articleCode),
    ];

    final visibleLessons = _selectedFilter == 'All'
        ? RightToFreedomData.articles
        : RightToFreedomData.articles
            .where((a) => a.articleCode == _selectedFilter)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Right to Freedom'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            // Hero summary card
            Container(
              padding: const EdgeInsets.all(20),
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
                    child: const Text(
                      'Articles 19–22',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.surface,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Right to Freedom',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.surface,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Protects personal liberty, freedom of expression, fair '
                    'trials, and safeguards against unlawful arrest so every '
                    'citizen can live freely and safely.',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.45,
                      color: AppColors.surface.withValues(alpha: 0.92),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Article filter chips
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final label = filters[index];
                  final isSelected = _selectedFilter == label;
                  return ChoiceChip(
                    label: Text(label),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() => _selectedFilter = label);
                    },
                    selectedColor: AppColors.primary,
                    backgroundColor: AppColors.surface,
                    labelStyle: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? AppColors.surface
                          : AppColors.textSecondary,
                    ),
                    side: BorderSide(
                      color: isSelected ? AppColors.primary : AppColors.border,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    showCheckmark: false,
                  );
                },
              ),
            ),
            const SizedBox(height: 18),

            // Article lessons
            ...visibleLessons.map(
              (lesson) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: ArticleLessonCard(lesson: lesson),
              ),
            ),

            const SizedBox(height: 8),
            const RealLifeSituationsSection(
              situations: RealLifeSituationsData.freedom,
            ),
            const SizedBox(height: 6),

            // Quick recap card
            RoundedCard(
              padding: const EdgeInsets.all(18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.primarySurface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.menu_book_outlined,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Quick Recap', style: textTheme.titleSmall),
                        const SizedBox(height: 4),
                        Text(
                          'Articles 19–22 guarantee core democratic freedoms, '
                          'fair legal treatment, the right to life with '
                          'dignity, and protection from arbitrary arrest.',
                          style: textTheme.bodyMedium?.copyWith(height: 1.45),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
