import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/feedback.dart' as model;

class FeedbackService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Fetch all feedback in real-time
  Stream<List<model.Feedback>> getFeedback() {
    return _firestore
        .collection('feedback')
        .orderBy('submittedAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => model.Feedback.fromFirestore(doc))
          .toList();
    });
  }

  /// Fetch feedback once (optional)
  Future<List<model.Feedback>> loadFeedback() async {
    final snapshot = await _firestore
        .collection('feedback')
        .orderBy('submittedAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => model.Feedback.fromFirestore(doc))
        .toList();
  }

  /// Submit learner feedback
  Future<void> submitFeedback({
    required String name,
    required String email,
    required String comments,
    required int rating,
    required String category,
  }) async {
    await _firestore.collection('feedback').add({
      'name': name,
      'email': email,
      'comments': comments,
      'rating': rating,
      'category': category,
      'submittedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Delete feedback (optional for admin)
  Future<void> deleteFeedback(String documentId) async {
    await _firestore.collection('feedback').doc(documentId).delete();
  }
}