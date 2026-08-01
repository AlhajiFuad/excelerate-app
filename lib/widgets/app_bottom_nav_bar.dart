import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// The four destinations shown in [AppBottomNavBar].
enum AppNavTab { home, internships, feedback, profile }

/// A frosted, gradient-accented bottom navigation bar with four tabs:
/// Home, Internships, Feedback (complaints/feedback), and Profile.
///
/// UI-only: [onTabSelected] just reports the tapped tab back to the
/// caller so the host screen can decide what (if anything) to do —
/// e.g. show a "coming soon" snackbar for tabs with no screen yet.
class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.selected,
    required this.onTabSelected,
  });

  final AppNavTab selected;
  final ValueChanged<AppNavTab> onTabSelected;

  static const _items = [
    (tab: AppNavTab.home, icon: Icons.home_rounded, label: 'Home'),
    (tab: AppNavTab.internships, icon: Icons.work_rounded, label: 'Internships'),
    (tab: AppNavTab.feedback, icon: Icons.feedback_rounded, label: 'Feedback'),
    (tab: AppNavTab.profile, icon: Icons.account_circle_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.96),
        border: const Border(top: BorderSide(color: AppColors.border, width: 1)),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            for (final item in _items)
              _NavTabButton(
                icon: item.icon,
                label: item.label,
                isSelected: selected == item.tab,
                onTap: () => onTabSelected(item.tab),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavTabButton extends StatelessWidget {
  const _NavTabButton({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: isSelected
              ? const LinearGradient(
                  colors: AppColors.primaryGradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 22,
              color: isSelected ? Colors.white : AppColors.textHint,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppTextStyles.caption.copyWith(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? Colors.white : AppColors.textHint,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
