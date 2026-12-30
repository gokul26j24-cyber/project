import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/services/bookmark_service.dart';
import '../../../../shared/widgets/rounded_card.dart';

class SavedItemsScreen extends StatefulWidget {
  const SavedItemsScreen({
    super.key,
    this.embedded = false,
  });

  final bool embedded;

  @override
  State<SavedItemsScreen> createState() => _SavedItemsScreenState();
}

class _SavedItemsScreenState extends State<SavedItemsScreen> {
  SavedItemType? _selectedType;

  Widget _buildBody(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final service = BookmarkService.instance;

    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        final allItems = service.items;
        final filtered = _selectedType == null
            ? allItems
            : allItems.where((i) => i.type == _selectedType).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.embedded) ...[
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Saved Items',
                            style: textTheme.headlineMedium,
                          ),
                        ),
                        if (allItems.isNotEmpty)
                          TextButton(
                            onPressed: service.clearAll,
                            child: const Text('Clear all'),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Your bookmarked rights, articles, and guides.',
                      style: textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 14),
                  ],
                  SizedBox(
                    height: 38,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _TypeChip(
                          label: 'All',
                          selected: _selectedType == null,
                          onSelected: () =>
                              setState(() => _selectedType = null),
                        ),
                        const SizedBox(width: 8),
                        ...SavedItemType.values.map(
                          (type) => Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: _TypeChip(
                              label: type.label,
                              selected: _selectedType == type,
                              onSelected: () =>
                                  setState(() => _selectedType = type),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: RoundedCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 34,
                          ),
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
                                child: const Icon(
                                  Icons.bookmark_border_rounded,
                                  size: 30,
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No saved items yet',
                                style: textTheme.titleMedium,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Tap the bookmark icon on any right, article, '
                                'or lesson to save it here for quick reading.',
                                style: textTheme.bodyMedium,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        return RoundedCard(
                          onTap: () =>
                              Navigator.of(context).pushNamed(item.route),
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: AppColors.primarySurface,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  item.icon,
                                  color: AppColors.primary,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Wrap(
                                      spacing: 6,
                                      runSpacing: 4,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.primarySurface,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            item.type.label,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.primary,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.surfaceMuted,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            item.badge,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.textSecondary,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      item.title,
                                      style: textTheme.titleSmall?.copyWith(
                                        fontSize: 14.5,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      item.summary,
                                      style: textTheme.bodySmall?.copyWith(
                                        color: AppColors.textSecondary,
                                        fontSize: 13,
                                        height: 1.4,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: 'Remove bookmark',
                                onPressed: () => service.remove(item.id),
                                icon: const Icon(
                                  Icons.bookmark_remove_outlined,
                                  size: 20,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.embedded) {
      return _buildBody(context);
    }

    final service = BookmarkService.instance;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Items'),
        actions: [
          ListenableBuilder(
            listenable: service,
            builder: (context, _) {
              if (service.items.isEmpty) return const SizedBox.shrink();
              return TextButton(
                onPressed: service.clearAll,
                child: const Text('Clear all'),
              );
            },
          ),
        ],
      ),
      body: SafeArea(child: _buildBody(context)),
    );
  }
}

class _TypeChip extends StatelessWidget {
  const _TypeChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
      selectedColor: AppColors.primary,
      backgroundColor: AppColors.surface,
      labelStyle: TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w600,
        color: selected ? AppColors.surface : AppColors.textSecondary,
      ),
      side: BorderSide(
        color: selected ? AppColors.primary : AppColors.border,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      showCheckmark: false,
    );
  }
}
