import 'package:cloud_firestore/cloud_firestore.dart';

class Program {
  final String id;
  final String title;
  final String description;
  final String duration;

  Program({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
  });

  factory Program.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return Program(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      duration: data['duration'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'duration': duration,
    };
  }
}