import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import 'picture_placeholder.dart';

/// A single stat card for the "Impact highlight" section, e.g.
/// a picture placeholder, a large bold number ("300+"), and a label
/// ("Opportunities"). Styled as a frosted white surface consistent
/// with the rest of the app's card language.
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          PicturePlaceholder(size: 52, icon: icon),
          const SizedBox(height: 16),
          Text(
          value,
          style: TextStyle(
            fontFamily: AppTextStyles.displayLarge.fontFamily,
            fontSize: 28,
            fontWeight: FontWeight.w700,
            height: 1.2,
            foreground: Paint()
              ..shader = const LinearGradient(colors: AppColors.primaryGradient)
                  .createShader(const Rect.fromLTWH(0, 0, 160, 40)),
          ),
        ),
                  const SizedBox(height: 4),
          Text(
            label,
            style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
