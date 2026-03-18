import 'package:cloud_firestore/cloud_firestore.dart';

class Notices {
  final String id;
  final String title;
  final String description;
  final String postedBy;
  final Timestamp createdAt;

  Notices({
    required this.id,
    required this.title,
    required this.description,
    required this.postedBy,
    required this.createdAt,
  });

  factory Notices.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    String postedByName = 'Faculty';
    final rawPostedBy = data['postedBy'];

    if (rawPostedBy is String) {
      postedByName = rawPostedBy;
    } else if (rawPostedBy is Map<String, dynamic>) {
      postedByName = rawPostedBy['name'] ?? 'Faculty';
    }

    return Notices(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      postedBy: postedByName,
      createdAt: data['createdAt'] ?? Timestamp.now(),
    );
  }

  static Map<String, dynamic> createData({
    required String title,
    required String description,
    required String postedBy,
  }) {
    return {
      'title': title,
      'description': description,
      'postedBy': postedBy,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  Map<String, dynamic> updateData() {
    return {'title': title, 'description': description};
  }
}
