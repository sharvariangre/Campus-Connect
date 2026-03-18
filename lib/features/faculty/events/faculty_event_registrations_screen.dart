import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FacultyEventRegistrationsScreen extends StatelessWidget {
  final String eventId;
  final String eventName;

  const FacultyEventRegistrationsScreen({
    super.key,
    required this.eventId,
    required this.eventName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Registered Students', style: TextStyle(fontSize: 18)),
            Text(
              eventName,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('event_registrations')
            .where('eventId', isEqualTo: eventId)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Something went wrong'));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No students have registered yet'));
          }

          final registrations = snapshot.data!.docs;

          return ListView.builder(
            itemCount: registrations.length,
            itemBuilder: (context, index) {
              final studentId = registrations[index]['studentId'];
              return _StudentTile(studentId: studentId);
            },
          );
        },
      ),
    );
  }
}

class _StudentTile extends StatelessWidget {
  final String studentId;

  const _StudentTile({required this.studentId});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DocumentSnapshot>(
      future: FirebaseFirestore.instance
          .collection('Students')
          .doc(studentId)
          .get(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const ListTile(title: Text('Loading student...'));
        }

        if (snapshot.hasError) {
          return const ListTile(title: Text('Error loading student'));
        }

        if (!snapshot.hasData || snapshot.data!.data() == null) {
          return const ListTile(
            leading: CircleAvatar(child: Icon(Icons.person_off)),
            title: Text('Student not found'),
            subtitle: Text('Student record missing'),
          );
        }

        final data = snapshot.data!.data() as Map<String, dynamic>;

        return ListTile(
          leading: const CircleAvatar(child: Icon(Icons.person)),
          title: Text(data['name'] ?? 'Unnamed Student'),
          subtitle: Text(data['email'] ?? ''),
        );
      },
    );
  }
}
