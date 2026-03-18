import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../attendance/faculty_student_list_screen.dart';

class FacultySelectSubjectScreen extends StatefulWidget {
  const FacultySelectSubjectScreen({super.key});

  @override
  State<FacultySelectSubjectScreen> createState() =>
      _FacultySelectSubjectScreenState();
}

class _FacultySelectSubjectScreenState
    extends State<FacultySelectSubjectScreen> {
  String? selectedSubjectId;

  @override
  Widget build(BuildContext context) {
    final facultyId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text('Select Subject')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('subjects')
              .where('facultyId', isEqualTo: facultyId)
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(
                child: Text('No subjects found for this faculty'),
              );
            }

            final subjects = snapshot.data!.docs;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Subject',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),

                DropdownButtonFormField<String>(
                  value: selectedSubjectId,
                  hint: const Text('Select subject'),
                  items: subjects.map((doc) {
                    final data = doc.data() as Map<String, dynamic>;
                    return DropdownMenuItem<String>(
                      value: doc.id,
                      child: Text('${data['code']} – ${data['name']}'),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedSubjectId = value;
                    });
                  },
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 24),

                ElevatedButton(
                  onPressed: selectedSubjectId == null
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => FacultyStudentListScreen(
                                subjectId: selectedSubjectId!,
                              ),
                            ),
                          );
                        },
                  child: const Text('Continue'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
