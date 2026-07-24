class Feedback {
  final int id;
  final String name;
  final String email;
  final String comments;

  Feedback({
    required this.id,
    required this.name,
    required this.email,
    required this.comments,
  });

  factory Feedback.fromJson(Map<String, dynamic> json) {
    return Feedback(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      comments: json['comments'],
    );
  }
}
