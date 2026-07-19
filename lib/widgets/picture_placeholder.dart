import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// A reusable gradient-ringed "picture" placeholder used anywhere a
/// card needs to stand in for an image (internship listings, home
/// screen hero cards, stat cards, etc). Renders as a soft-filled shape
/// with a small icon, echoing the [AppLogo] treatment for visual
/// consistency across the app.
///
/// Pass [icon] to show a meaningful glyph (e.g. a briefcase for a
/// "team" card); omit it to fall back to a plain "(Pic)" label like
/// the original wireframes.
class PicturePlaceholder extends StatelessWidget {
  const PicturePlaceholder({
    super.key,
    this.size = 56,
    this.icon,
    this.shape = BoxShape.circle,
    this.borderRadius,
  });

  final double size;
  final IconData? icon;
  final BoxShape shape;

  /// Only used when [shape] is [BoxShape.rectangle].
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: shape,
        borderRadius: shape == BoxShape.rectangle
            ? (borderRadius ?? BorderRadius.circular(size * 0.28))
            : null,
        gradient: const LinearGradient(
          colors: AppColors.primaryGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          shape: shape,
          borderRadius: shape == BoxShape.rectangle
              ? (borderRadius ?? BorderRadius.circular(size * 0.24))
              : null,
          color: AppColors.surfaceMuted,
        ),
        alignment: Alignment.center,
        child: icon != null
            ? Icon(icon, size: size * 0.42, color: AppColors.textSecondary)
            : Text(
                '(Pic)',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                  fontSize: size * 0.16,
                ),
              ),
      ),
    );
  }
}