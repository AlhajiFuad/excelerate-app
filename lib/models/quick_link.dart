import 'package:flutter/material.dart';

/// A single tappable quick-link row on the learner Home screen
/// (e.g. "Profile section", "Explore internships section").
class QuickLink {
  const QuickLink({
    required this.label,
    required this.icon,
  });

  final String label;
  final IconData icon;
}

/// Dummy quick links matching the Home Page 1 wireframe. UI-only.
const List<QuickLink> dummyQuickLinks = [
  QuickLink(label: 'Profile section', icon: Icons.person_outline_rounded),
  QuickLink(label: 'Explore internships section', icon: Icons.work_outline_rounded),
  QuickLink(label: 'Career Advice section', icon: Icons.school_outlined),
];
