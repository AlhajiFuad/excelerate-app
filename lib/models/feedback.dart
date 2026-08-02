import 'package:cloud_firestore/cloud_firestore.dart';

class Feedback {
  final String id;
  final String name;
  final String email;
  final String comments;

  Feedback({
    required this.id,
    required this.name,
    required this.email,
    required this.comments,
  });

  /// JSON constructor (optional - keeps compatibility)
  factory Feedback.fromJson(Map<String, dynamic> json) {
    return Feedback(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      comments: json['comments'] ?? '',
    );
  }

  /// Firestore constructor
  factory Feedback.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return Feedback(
      id: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      comments: data['comments'] ?? '',
    );
  }

  /// Convert model to Firestore document
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'comments': comments,
    };
  }
}