import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_colors.dart';
import '../../core/services/bookmark_service.dart';

class BookmarkButton extends StatelessWidget {
  const BookmarkButton({
    super.key,
    required this.item,
    this.color,
    this.size = 22,
  });

  final SavedItem item;
  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final service = BookmarkService.instance;

    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        final saved = service.isSaved(item.id);
        return IconButton(
          tooltip: saved ? 'Remove bookmark' : 'Save bookmark',
          onPressed: () {
            final nowSaved = service.toggle(item);
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(
                    nowSaved
                        ? 'Saved "${item.title}"'
                        : 'Removed from Saved Items',
                  ),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: AppColors.primaryDark,
                  duration: const Duration(seconds: 2),
                ),
              );
          },
          icon: Icon(
            saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
            size: size,
            color: saved ? AppColors.primary : (color ?? AppColors.textMuted),
          ),
        );
      },
    );
  }
}
