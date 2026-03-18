import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FacultyStudentListScreen extends StatefulWidget {
  final String subjectId;

  const FacultyStudentListScreen({super.key, required this.subjectId});

  @override
  State<FacultyStudentListScreen> createState() =>
      _FacultyStudentListScreenState();
}

class _FacultyStudentListScreenState extends State<FacultyStudentListScreen> {
  final Map<String, bool> attendanceMap = {};
  bool submitted = false;
  bool alreadyMarkedToday = false;
  Future<bool> _attendanceAlreadyMarked() async {
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);

    final snapshot = await FirebaseFirestore.instance
        .collection('attendance')
        .where('subjectId', isEqualTo: widget.subjectId)
        .where('date', isEqualTo: Timestamp.fromDate(todayDate))
        .limit(1)
        .get();

    return snapshot.docs.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final facultyId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text('Mark Attendance')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('Students')
            .orderBy('name')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No students found'));
          }

          final students = snapshot.data!.docs;
          for (final doc in students) {
            attendanceMap.putIfAbsent(doc.id, () => true);
          }

          final total = attendanceMap.length;
          final present = attendanceMap.values.where((v) => v).length;
          final absent = total - present;

          return Column(
            children: [
              if (submitted)
                Container(
                  margin: const EdgeInsets.all(12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Attendance Summary',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('Total Students : $total'),
                      Text('Present : $present'),
                      Text('Absent : $absent'),
                    ],
                  ),
                ),

              Expanded(
                child: ListView.builder(
                  itemCount: students.length,
                  itemBuilder: (context, index) {
                    final studentDoc = students[index];
                    final data = studentDoc.data() as Map<String, dynamic>;
                    final studentId = studentDoc.id;

                    final isPresent = attendanceMap[studentId] ?? true;

                    return ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.person)),
                      title: Text(data['name'] ?? 'Unnamed Student'),
                      subtitle: Text(data['email'] ?? ''),
                      trailing: Switch(
                        value: isPresent,
                        activeColor: Theme.of(context).colorScheme.primary,
                        inactiveThumbColor: Colors.red,
                        inactiveTrackColor: Colors.red.withOpacity(0.4),
                        onChanged: submitted
                            ? null
                            : (value) {
                                setState(() {
                                  attendanceMap[studentId] = value;
                                });
                              },
                      ),
                    );
                  },
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: submitted || alreadyMarkedToday
                        ? null
                        : () async {
                            final isAlreadyMarked =
                                await _attendanceAlreadyMarked();

                            if (isAlreadyMarked) {
                              setState(() {
                                alreadyMarkedToday = true;
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Attendance already marked for today',
                                  ),
                                ),
                              );
                              return;
                            }

                            final batch = FirebaseFirestore.instance.batch();
                            final today = DateTime.now();
                            final todayDate = DateTime(
                              today.year,
                              today.month,
                              today.day,
                            );

                            for (final entry in attendanceMap.entries) {
                              final docRef = FirebaseFirestore.instance
                                  .collection('attendance')
                                  .doc();

                              batch.set(docRef, {
                                'studentId': entry.key,
                                'subjectId': widget.subjectId,
                                'date': Timestamp.fromDate(todayDate),
                                'status': entry.value ? 'present' : 'absent',
                                'markedBy': facultyId,
                              });
                            }

                            await batch.commit();

                            setState(() {
                              submitted = true;
                            });
                          },
                    child: const Text('Submit Attendance'),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
