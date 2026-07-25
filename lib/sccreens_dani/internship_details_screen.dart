import 'package:flutter/material.dart';

import '../models/internship_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/picture_placeholder.dart';

class InternshipDetailsScreen extends StatefulWidget {
  final Internship internship;

  const InternshipDetailsScreen({
    super.key,
    required this.internship,
  });

  @override
  State<InternshipDetailsScreen> createState() =>
      _InternshipDetailsScreenState();
}

class _InternshipDetailsScreenState extends State<InternshipDetailsScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDetails();
  }

  Future<void> _loadDetails() async {
    // TODO(backend): replace this simulated delay with a real fetch,
    // e.g. await internshipService.fetchDetails(widget.internship.id);
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: _isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : _InternshipDetailsContent(internship: widget.internship),
      ),
    );
  }
}

class _InternshipDetailsContent extends StatelessWidget {
  const _InternshipDetailsContent({required this.internship});

  final Internship internship;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back button
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
          ),

          const SizedBox(height: 10),

          // Internship image
          const Center(
            child: PicturePlaceholder(
              size: 120,
              icon: Icons.business_center_rounded,
            ),
          ),

          const SizedBox(height: 25),

          // Title
          Text(
            internship.title,
            style: AppTextStyles.headline.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          // Role
          Text(
            internship.role,
            style: AppTextStyles.body.copyWith(
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 30),

          // Supported By
          Text(
            "Supported By",
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: AppColors.primaryGradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryShadow,
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Text(
              internship.supportedBy,
              style: AppTextStyles.body.copyWith(color: Colors.white),
            ),
          ),

          const SizedBox(height: 30),

          // Description
          Text(
            "About Internship",
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            internship.description,
            style: AppTextStyles.body,
          ),

          const SizedBox(height: 30),

          // Program Details Gradient Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: AppColors.primaryGradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryShadow,
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: _InfoCardOnGradient(
                    title: "Rewards",
                    value: internship.rewards,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _InfoCardOnGradient(
                    title: "Scholarship",
                    value: internship.scholarship,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // Skills
          Text(
            "Acquire Skills",
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: internship.skills
                .map(
                  (skill) => Chip(
                    label: Text(skill),
                  ),
                )
                .toList(),
          ),

          const SizedBox(height: 30),

          // Duration
          Row(
            children: [
              Text(
                "Duration:",
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 10),
              Chip(
                label: Text(internship.duration),
              ),
            ],
          ),

          const SizedBox(height: 40),

          // Apply Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              child: const Text("APPLY NOW"),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCardOnGradient extends StatelessWidget {
  const _InfoCardOnGradient({
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white70,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: AppTextStyles.body.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}