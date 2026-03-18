import 'package:flutter/material.dart';
import '../../../models/faculty_model.dart';

class FacultyDetailScreen extends StatelessWidget {
  final FacultyModel faculty;

  const FacultyDetailScreen({super.key, required this.faculty});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Faculty Details')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(faculty.name, style: Theme.of(context).textTheme.titleLarge),

            const SizedBox(height: 8),
            Text(
              faculty.designation,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            Text(
              faculty.department,
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 20),

            Text(
              'Qualifications',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(faculty.qualifications),

            const SizedBox(height: 16),
            Text('Email', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(faculty.email),
          ],
        ),
      ),
    );
  }
}
