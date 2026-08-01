import 'package:flutter/material.dart';
import '/models/internship_model.dart';
import '/services/internship_service.dart';
import '/theme/app_colors.dart';
import '/widgets/admin_page_header.dart';
import '/widgets/internship_card.dart';
import 'internship_details_screen.dart';

class AvailableInternshipsScreen extends StatelessWidget {
  const AvailableInternshipsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: StreamBuilder<List<Internship>>(
          stream: InternshipService().streamInternships(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Text('Failed to load internships: ${snapshot.error}'),
              );
            }

            final internships = snapshot.data ?? [];

            if (internships.isEmpty) {
              return const Center(
                child: Text('No internships available right now.'),
              );
            }

            return ListView(
              padding: const EdgeInsets.fromLTRB(
                20,
                16,
                20,
                28,
              ),
              children: [
                AdminPageHeader(
                  title: 'Excelerate',
                  subtitle: 'Available Internships',
                  onAvatarTap: () {},
                ),

                const SizedBox(height: 24),

                for (final internship in internships)
                  Padding(
                    padding: const EdgeInsets.only(
                      bottom: 16,
                    ),
                    child: InternshipCard(
                      title: internship.title,
                      role: internship.role,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => InternshipDetailsScreen(
                              internship: internship,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}