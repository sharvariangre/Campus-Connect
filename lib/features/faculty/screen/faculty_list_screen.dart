import 'package:flutter/material.dart';
import '../services/faculty_service.dart';
import '../../../models/faculty_model.dart';
import 'faculty_detail_screen.dart';

class FacultyListScreen extends StatelessWidget {
  const FacultyListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = FacultyService();

    return Scaffold(
      appBar: AppBar(title: const Text('Faculty')),
      body: StreamBuilder<List<FacultyModel>>(
        stream: service.getFacultyList(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Something went wrong'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No faculty available'));
          }

          final facultyList = snapshot.data!;

          return ListView.builder(
            itemCount: facultyList.length,
            itemBuilder: (context, index) {
              final faculty = facultyList[index];

              return ListTile(
                leading: CircleAvatar(
                  child: Text(
                    faculty.name.isNotEmpty
                        ? faculty.name[0].toUpperCase()
                        : '?',
                  ),
                ),
                title: Text(faculty.name),
                subtitle: Text(
                  '${faculty.designation} • ${faculty.department}',
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FacultyDetailScreen(faculty: faculty),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
