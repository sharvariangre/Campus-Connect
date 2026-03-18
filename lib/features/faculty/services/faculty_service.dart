import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../models/faculty_model.dart';

class FacultyService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<FacultyModel>> getFacultyList() {
    return _firestore
        .collection('faculty')
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return FacultyModel.fromFirestore(doc.id, doc.data());
          }).toList();
        });
  }
}
