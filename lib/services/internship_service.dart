import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/internship_model.dart';

class InternshipService {
  final CollectionReference _internshipsRef = FirebaseFirestore.instance
      .collection('internships');

  Stream<List<Internship>> streamInternships() {
    return _internshipsRef.snapshots().map((snapshot) {
      return snapshot.docs
          .map(
            (doc) => Internship.fromJson(
              doc.data() as Map<String, dynamic>,
              id: doc.id,
            ),
          )
          .toList();
    });
  }

  Future<void> addInternship(Internship internship) {
    return _internshipsRef.add(_toMap(internship));
  }

  Future<void> updateInternship(String docId, Internship internship) {
    return _internshipsRef.doc(docId).update(_toMap(internship));
  }

  Future<void> deleteInternship(String docId) {
    return _internshipsRef.doc(docId).delete();
  }

  Map<String, dynamic> _toMap(Internship internship) {
    return {
      'title': internship.title,
      'role': internship.role,
      'description': internship.description,
      'scholarship': internship.scholarship,
      'duration': internship.duration,
      'skills': internship.skills,
      'supportedBy': internship.supportedBy,
      'rewards': internship.rewards,
      'applicationDeadline': internship.applicationDeadline.toIso8601String(),
      'startDate': internship.startDate.toIso8601String(),
    };
  }
}
