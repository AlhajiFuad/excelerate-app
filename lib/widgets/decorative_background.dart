import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Full-bleed brand gradient background used behind Login/Signup,
/// matching the Excelerate logo's orange -> red -> pink sweep.
class DecorativeBackground extends StatelessWidget {
  const DecorativeBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: AppColors.primaryGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    );
  }
}