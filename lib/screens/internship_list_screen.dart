import 'package:flutter/material.dart';
import 'admin_home_screen.dart';
import 'learner_list_screen.dart';
import 'admin_dashboard_page1.dart';

class InternshipListScreen extends StatelessWidget {
  const InternshipListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final internships = [
      {
        'title': 'Flutter Virtual Internship',
        'level': 'Intermediate',
        'duration': '8 Weeks',
        'percent': 0.75,
      },
      {
        'title': 'Prompt Engineering Research Remote Internship',
        'level': 'Advanced',
        'duration': '12 Weeks',
        'percent': 0.60,
      },
      {
        'title': 'Data Visualization Trainee Early Remote Internship',
        'level': 'Beginner',
        'duration': '6 Weeks',
        'percent': 0.45,
      },
      {
        'title': 'Project Management Associate Early Remote Internship',
        'level': 'Intermediate',
        'duration': '10 Weeks',
        'percent': 0.80,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF3F1F8),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: const [
                Icon(Icons.grid_view_rounded, color: ratePink),
                SizedBox(width: 8),
                Text(
                  'Program Listing',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: navyBlue,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),

            // Filter dropdowns
            Row(
              children: [
                Expanded(child: _filterChip('Category')),
                const SizedBox(width: 8),
                Expanded(child: _filterChip('Level')),
                const SizedBox(width: 8),
                Expanded(child: _filterChip('Duration')),
              ],
            ),
            const SizedBox(height: 16),

            ...internships.map(
              (internship) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [adminPurple, ratePink],
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '${((internship['percent'] as double) * 100).toInt()}%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            internship['title'] as String,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Chip(
                                label: Text(
                                  internship['level'] as String,
                                  style: const TextStyle(fontSize: 11),
                                ),
                                backgroundColor: Colors.grey[200],
                              ),
                              const SizedBox(width: 6),
                              Chip(
                                label: Text(
                                  internship['duration'] as String,
                                  style: const TextStyle(fontSize: 11),
                                ),
                                backgroundColor: Colors.grey[200],
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: excelOrange,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                ),
                                child: const Text('Edit'),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: adminPurple,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                ),
                                child: const Text('Publish'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AdminHomeScreen()),
            );
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const LearnerListScreen(),
              ),
            );
          } else if (index == 3) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const AdminDashboardPage1(),
              ),
            );
          }
        },
        selectedItemColor: excelOrange,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Internships',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Learners'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  static Widget _filterChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 12)),
          const Icon(Icons.arrow_drop_down, size: 18),
        ],
      ),
    );
  }
}
