import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_colors.dart';

/// Reusable vector logo emblem for Freedia.
class FreediaLogo extends StatelessWidget {
  const FreediaLogo({
    super.key,
    this.size = 96,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    final radius = size * 0.28;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.24),
            blurRadius: size * 0.28,
            offset: Offset(0, size * 0.1),
          ),
        ],
      ),
      child: Center(
        child: Icon(
          Icons.balance_rounded,
          color: AppColors.surface,
          size: size * 0.52,
        ),
      ),
    );
  }
}
