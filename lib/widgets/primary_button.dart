import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';

/// The app's primary call-to-action button.
///
/// Renders a gradient-filled, rounded button with:
/// - a built-in loading state (spinner replaces label, tap disabled)
/// - a subtle scale-down "press" animation for tactile feedback
/// - an optional outlined/secondary style via [isOutlined]
class PrimaryButton extends StatefulWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final IconData? icon;

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  double _scale = 1.0;

  bool get _isDisabled => widget.isLoading || widget.onPressed == null;

  void _setPressed(bool pressed) {
    if (_isDisabled) return;
    setState(() => _scale = pressed ? 0.97 : 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final child = AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: widget.isLoading
          ? const SizedBox(
              key: ValueKey('loading'),
              height: 22,
              width: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2.4,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            )
          : Row(
              key: const ValueKey('label'),
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.icon != null) ...[
                  Icon(widget.icon,
                      size: 20,
                      color: widget.isOutlined
                          ? AppColors.primary
                          : Colors.white),
                  const SizedBox(width: 10),
                ],
                Text(
                  widget.label,
                  style: AppTextStyles.button.copyWith(
                    color: widget.isOutlined
                        ? AppColors.primary
                        : Colors.white,
                  ),
                ),
              ],
            ),
    );

    return GestureDetector(
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) => _setPressed(false),
      onTapCancel: () => _setPressed(false),
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: AnimatedOpacity(
          opacity: _isDisabled && !widget.isLoading ? 0.6 : 1.0,
          duration: const Duration(milliseconds: 150),
          child: SizedBox(
            height: 54,
            width: double.infinity,
            child: widget.isOutlined
                ? OutlinedButton(
                    onPressed: _isDisabled ? null : widget.onPressed,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.border, width: 1.4),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(AppTheme.radiusMedium),
                      ),
                    ),
                    child: child,
                  )
                  : Container(
                          decoration: BoxDecoration(
                            // color: AppColors.primaryButtonColor,
                             gradient: const LinearGradient(
                              colors: AppColors.primaryGradient,
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryShadow,
                                blurRadius: 18,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                              onTap: _isDisabled ? null : widget.onPressed,
                              child: Center(child: child),
                            ),
                          ),
                        ),
          ),
        ),
      ),
    );
  }
}



//                    : Ink(
//                     decoration: BoxDecoration(
//                       color: AppColors.primaryButtonColor,
//                       borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
//                       boxShadow: [
//                         BoxShadow(
//                           color: AppColors.primaryShadow,
//                           blurRadius: 18,
//                           offset: const Offset(0, 8),
//                         ),
//                       ],
//                     ),
//                     child: InkWell(
//                       borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
//                       onTap: _isDisabled ? null : widget.onPressed,
//                       child: Center(child: child),
//                     ),
//                   ),
