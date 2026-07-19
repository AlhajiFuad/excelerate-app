class Internship {
  final String title;
  final String role;
  final String description;
  final String scholarship;
  final String duration;
  final List<String> skills;
  final String supportedBy;
  final String rewards;

  /// When applications close for this internship.
  final DateTime applicationDeadline;

  /// When the internship cohort actually starts.
  final DateTime startDate;

  const Internship({
    required this.title,
    required this.role,
    required this.description,
    required this.scholarship,
    required this.duration,
    required this.skills,
    required this.supportedBy,
    required this.rewards,
    required this.applicationDeadline,
    required this.startDate,
  });

  int get daysUntilDeadline =>
      applicationDeadline.difference(DateTime.now()).inDays;

  bool get isClosingSoon => daysUntilDeadline <= 5 && daysUntilDeadline >= 0;
}