import 'package:cloud_firestore/cloud_firestore.dart';

class CampusPost {
  final String id;
  final String type;
  final String text;
  final String? fileUrl;
  final DateTime createdAt;
  final String facultyName;
  final String facultyId;

  CampusPost({
    required this.id,
    required this.type,
    required this.text,
    this.fileUrl,
    required this.createdAt,
    required this.facultyName,
    required this.facultyId,
  });

  factory CampusPost.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();

    if (data == null) {
      throw Exception('Post data is null');
    }

    final timestamp = data['createdAt'];

    return CampusPost(
      id: doc.id,
      type: data['type'] ?? 'message',
      text: data['text'] ?? '',
      fileUrl: data['fileUrl'],
      facultyName: data['facultyName'] ?? 'Faculty',
      facultyId: data['facultyId'] ?? '',
      createdAt: timestamp is Timestamp ? timestamp.toDate() : DateTime.now(),
    );
  }
}
