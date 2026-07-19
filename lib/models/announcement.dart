import 'package:flutter/material.dart';

class Announcement {
  final String title;
  final String message;
  final IconData icon;
  final DateTime date;

  const Announcement({
    required this.title,
    required this.message,
    required this.icon,
    required this.date,
  });
}

final List<Announcement> dummyAnnouncements = [
  Announcement(
    title: 'Winter Cohort Applications Open',
    message: 'Applications for the next batch of internships are now live. Apply before slots run out!',
    icon: Icons.campaign_rounded,
    date: DateTime.now().subtract(const Duration(days: 1)),
  ),
  Announcement(
    title: 'New AI Track Added',
    message: 'We just added two new AI-focused internship tracks — check them out below.',
    icon: Icons.auto_awesome_rounded,
    date: DateTime.now().subtract(const Duration(days: 3)),
  ),
  Announcement(
    title: 'Certificate Delivery Update',
    message: 'Completion certificates for last month\'s cohort are being issued this week.',
    icon: Icons.workspace_premium_rounded,
    date: DateTime.now().subtract(const Duration(days: 6)),
  ),
];
