import 'package:cloud_firestore/cloud_firestore.dart';
import '/models/program.dart';

class ProgramService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Stream all programs from Firestore
  Stream<List<Program>> getPrograms() {
    return _firestore.collection('programs').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Program.fromFirestore(doc);
      }).toList();
    });
  }

  /// Fetch once instead of streaming
  Future<List<Program>> loadPrograms() async {
    final snapshot = await _firestore.collection('programs').get();

    return snapshot.docs.map((doc) {
      return Program.fromFirestore(doc);
    }).toList();
  }
}