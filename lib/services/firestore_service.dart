import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/notice_model.dart';
import '../models/event_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Notices>> getLatestNotices({int limit = 3}) {
    return _db
        .collection('Notices')
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Notices.fromFirestore(doc)).toList(),
        );
  }

  Stream<List<Notices>> getNotices() {
    return _db
        .collection('Notices')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Notices.fromFirestore(doc)).toList(),
        );
  }

  Stream<List<Events>> getEvents() {
    return FirebaseFirestore.instance
        .collection('Events')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Events.fromFirestore(doc.data(), doc.id))
              .toList(),
        );
  }
}
