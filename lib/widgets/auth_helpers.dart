import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Footer row used at the bottom of Login/Signup screens, e.g.
/// "Don't have an account?  Sign Up"
class AuthFooterLink extends StatelessWidget {
  const AuthFooterLink({
    super.key,
    required this.promptText,
    required this.actionText,
    required this.onTap,
  });

  final String promptText;
  final String actionText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(promptText, style: AppTextStyles.body.copyWith(color: AppColors.textSecondary)),
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            child: Text(actionText, style: AppTextStyles.link),
          ),
        ),
      ],
    );
  }
}

/// A simple animated fade+slide wrapper used to stagger-in form
/// sections for a more polished first-load feel.
class FadeSlideIn extends StatelessWidget {
  const FadeSlideIn({
    super.key,
    required this.child,
    this.delayMs = 0,
    this.duration = const Duration(milliseconds: 500),
  });

  final Widget child;
  final int delayMs;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final totalMs = duration.inMilliseconds + delayMs;
    final double delayFraction = totalMs == 0 ? 0 : delayMs / totalMs;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: totalMs == 0 ? 1 : totalMs),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        // Simple delayed-start easing: hold at 0 during the delay window,
        // then ease in for the remainder of the animation.
        final remaining = (1 - delayFraction).clamp(0.001, 1.0);
        final adjusted = ((value - delayFraction) / remaining).clamp(0.0, 1.0);
        return Opacity(
          opacity: adjusted,
          child: Transform.translate(
            offset: Offset(0, (1 - adjusted) * 16),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
