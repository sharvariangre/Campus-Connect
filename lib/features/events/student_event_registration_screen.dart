import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/theme/app_colors.dart';

class StudentEventRegistrationScreen extends StatelessWidget {
  final String eventId;
  final String eventName;
  final String venue;

  const StudentEventRegistrationScreen({
    super.key,
    required this.eventId,
    required this.eventName,
    required this.venue,
  });

  Future<void> _register(BuildContext context) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final regRef = FirebaseFirestore.instance
        .collection('event_registrations')
        .doc('${eventId}_${user.uid}');

    final snapshot = await regRef.get();

    if (snapshot.exists) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You are already registered')),
      );
      return;
    }

    await regRef.set({
      'eventId': eventId,
      'studentId': user.uid,
      'registeredAt': FieldValue.serverTimestamp(),
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Registration successful')));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Registration'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              eventName,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text('Venue: $venue'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () => _register(context),
                child: const Text('Confirm Registration'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
