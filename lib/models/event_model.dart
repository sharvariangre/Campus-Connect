import 'package:cloud_firestore/cloud_firestore.dart';

class Events {
  final String id;
  final String name;
  final String description;
  final DateTime dateTime;
  final String venue;
  final String imageUrl;

  Events({
    required this.id,
    required this.name,
    required this.description,
    required this.dateTime,
    required this.venue,
    required this.imageUrl,
  });

  factory Events.fromFirestore(Map<String, dynamic> data, String id) {
    return Events(
      id: id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      dateTime: (data['dateTime'] as Timestamp).toDate(),
      venue: data['venue'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
    );
  }
}
