class Internship {
  final String? id;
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
    this.id,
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

  factory Internship.fromJson(Map<String, dynamic> json, {String? id}) {
    return Internship(
      id: id,
      title: json['title'],
      role: json['role'],
      description: json['description'],
      scholarship: json['scholarship'],
      duration: json['duration'],
      skills: List<String>.from(json['skills']),
      supportedBy: json['supportedBy'],
      rewards: json['rewards'],
      applicationDeadline: DateTime.parse(json['applicationDeadline']),
      startDate: DateTime.parse(json['startDate']),
    );
  }

  int get daysUntilDeadline =>
      applicationDeadline.difference(DateTime.now()).inDays;

  bool get isClosingSoon => daysUntilDeadline <= 5 && daysUntilDeadline >= 0;
}
