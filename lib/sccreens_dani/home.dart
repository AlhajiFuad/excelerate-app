import 'package:flutter/material.dart';

// import '../data/dummy_internships.dart';
import '../models/internship_model.dart';
import '../services/internship_loader.dart';

import '../models/announcement.dart'; // <-- NEW
import '../models/impact_stat.dart';
import '../models/quick_link.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import '../widgets/admin_page_header.dart';
import '../widgets/announcement_card.dart'; // <-- NEW
import '../widgets/internship_timing_card.dart'; // <-- NEW
import '../widgets/picture_placeholder.dart';
import '../widgets/quick_link_card.dart';
import '../widgets/stat_card.dart';

/// Learner Home screen — UI only.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    this.onExploreInternshipsTap,
  });

  final VoidCallback? onExploreInternshipsTap;
  void _handleQuickLinkTap(BuildContext context, String label) {
  if (label == 'Explore internships section') {
    onExploreInternshipsTap?.call();
    return;
  }

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('$label — UI placeholder'),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          children: [
            AdminPageHeader(
              title: 'Excelerate',
              subtitle: 'Home',
              onAvatarTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Profile — UI placeholder'),
                  ),
                );
              },
            ),

            const SizedBox(height: 22),

            // Welcome Hero
            const _WelcomeHeroCard(),

            const SizedBox(height: 16),

            // Info Cards
            Row(
              children: const [
                Expanded(
                  child: _InfoTileCard(
                    title: 'Cooperate among the team members',
                    icon: Icons.groups_2_outlined,
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: _InfoTileCard(
                    title: 'Deliver work on time',
                    icon: Icons.schedule_rounded,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // ============== NEW: Announcements ==============
            Text(
              'Announcements',
              style: AppTextStyles.title,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 130,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: dummyAnnouncements.length,
                itemBuilder: (context, index) => AnnouncementCard(
                  announcement: dummyAnnouncements[index],
                ),
              ),
            ),
            // ============== END Announcements ==============

            const SizedBox(height: 32),

            // ============== NEW: Upcoming Internship Timings ==============
            Text(
              'Upcoming internship timings',
              style: AppTextStyles.title,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 165,
              child: FutureBuilder<List<Internship>>(
                future: loadDummyInternships(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final internships = snapshot.data!;
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: internships.length,
                    itemBuilder: (context, index) {
                      final internship = internships[index];
                      return InternshipTimingCard(
                        internship: internship,
                        onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${internship.title} — UI placeholder'),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            // ============== END Upcoming Internship Timings ==============

            const SizedBox(height: 32),

            // Quick Links
            for (final link in dummyQuickLinks) ...[
              QuickLinkCard(
                label: link.label,
                icon: link.icon,
                onTap: () => _handleQuickLinkTap(context, link.label),
              ),
              const SizedBox(height: 14),
            ],

            const SizedBox(height: 18),

            // Impact Highlight
            Text(
              'Impact highlight',
              style: AppTextStyles.title,
            ),

            const SizedBox(height: 16),

            for (final stat in dummyImpactStats) ...[
              StatCard(
                value: stat.value,
                label: stat.label,
                icon: stat.icon,
              ),
              const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }
}

/// Welcome Hero Card
class _WelcomeHeroCard extends StatelessWidget {
  const _WelcomeHeroCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome to Excelerate!',
                  style: AppTextStyles.title.copyWith(fontSize: 19),
                ),
                const SizedBox(height: 10),
                Text(
                  'Get ready to jumpstart your career',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          const PicturePlaceholder(
            size: 60,
            icon: Icons.auto_awesome_rounded,
          ),
        ],
      ),
    );
  }
}

/// Small info tile
class _InfoTileCard extends StatelessWidget {
  const _InfoTileCard({
    required this.title,
    required this.icon,
  });

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(
          AppTheme.radiusLarge,
        ),
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w700,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 18),
          Align(
            alignment: Alignment.centerRight,
            child: PicturePlaceholder(
              size: 44,
              icon: icon,
            ),
          ),
        ],
      ),
    );
  }
}
