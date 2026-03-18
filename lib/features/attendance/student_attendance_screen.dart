import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StudentAttendanceScreen extends StatelessWidget {
  const StudentAttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final studentId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text('My Attendance')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('attendance')
            .where('studentId', isEqualTo: studentId)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No attendance records found'));
          }

          final records = snapshot.data!.docs;

          final Map<String, List<QueryDocumentSnapshot>> bySubject = {};

          for (final doc in records) {
            final subjectId = doc['subjectId'];
            bySubject.putIfAbsent(subjectId, () => []);
            bySubject[subjectId]!.add(doc);
          }

          final totalClasses = records.length;
          final totalPresent = records
              .where((r) => r['status'] == 'present')
              .length;
          final totalAbsent = totalClasses - totalPresent;

          final double overallPercent = (totalPresent / totalClasses) * 100;

          final bool isEligible = overallPercent >= 75;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isEligible ? Colors.green.shade50 : Colors.red.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isEligible ? Colors.green : Colors.red,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      isEligible
                          ? Icons.check_circle
                          : Icons.warning_amber_rounded,
                      color: isEligible ? Colors.green : Colors.red,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        isEligible
                            ? 'You are eligible for exams (Attendance ≥ 75%)'
                            : 'Attendance below 75%. You may be detained.',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: isEligible ? Colors.green : Colors.red,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Overall Attendance',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Total Classes : $totalClasses'),
                    Text('Present : $totalPresent'),
                    Text('Absent : $totalAbsent'),
                    const SizedBox(height: 6),
                    Text(
                      'Attendance : ${overallPercent.toStringAsFixed(1)}%',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Subject-wise Attendance',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 12),

              ...bySubject.entries.map((entry) {
                return _SubjectAttendanceCard(
                  subjectId: entry.key,
                  records: entry.value,
                );
              }).toList(),
            ],
          );
        },
      ),
    );
  }
}

class _SubjectAttendanceCard extends StatelessWidget {
  final String subjectId;
  final List<QueryDocumentSnapshot> records;

  const _SubjectAttendanceCard({
    required this.subjectId,
    required this.records,
  });

  @override
  Widget build(BuildContext context) {
    final total = records.length;
    final present = records.where((r) => r['status'] == 'present').length;
    final absent = total - present;

    final double percent = (present / total) * 100;
    final bool eligible = percent >= 75;

    return FutureBuilder<DocumentSnapshot>(
      future: FirebaseFirestore.instance
          .collection('subjects')
          .doc(subjectId)
          .get(),
      builder: (context, snapshot) {
        final subjectName = snapshot.hasData && snapshot.data!.data() != null
            ? (snapshot.data!.data() as Map<String, dynamic>)['name']
            : 'Unknown Subject';

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                subjectName,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text('Total : $total'),
              Text('Present : $present'),
              Text('Absent : $absent'),
              const SizedBox(height: 6),
              Text(
                'Attendance : ${percent.toStringAsFixed(1)}%',
                style: TextStyle(
                  color: eligible ? Colors.green : Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (!eligible)
                const Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Text(
                    'Below 75% requirement',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
