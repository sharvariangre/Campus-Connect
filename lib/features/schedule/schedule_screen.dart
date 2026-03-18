import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  String selectedDay = 'mon';

  final List<Map<String, String>> days = [
    {'key': 'mon', 'label': 'Mon'},
    {'key': 'Tue', 'label': 'Tue'},
    {'key': 'Wed', 'label': 'Wed'},
    {'key': 'Thurs', 'label': 'Thu'},
    {'key': 'fri', 'label': 'Fri'},
    {'key': 'sat', 'label': 'Sat'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Class Schedule')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Wrap(
              spacing: 8,
              alignment: WrapAlignment.center,
              children: days.map((day) {
                final bool isSelected = selectedDay == day['key'];
                return ChoiceChip(
                  label: Text(day['label']!),
                  selected: isSelected,
                  onSelected: (_) {
                    setState(() {
                      selectedDay = day['key']!;
                    });
                  },
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 8),
          Expanded(
            child: FutureBuilder<DocumentSnapshot>(
              future: FirebaseFirestore.instance
                  .collection('schedules')
                  .doc('6W3d38WSV54SDJqkWeSL')
                  .get(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data == null) {
                  return const Center(child: Text('No data found'));
                }

                final data = snapshot.data!.data() as Map<String, dynamic>;

                final List lectures = data[selectedDay] ?? [];

                if (lectures.isEmpty) {
                  return const Center(child: Text('No lectures scheduled'));
                }

                return ListView.builder(
                  itemCount: lectures.length,
                  itemBuilder: (context, index) {
                    final lecture = lectures[index] as Map<String, dynamic>;

                    final String subjectName = lecture['subjectName'] ?? '';
                    final String facultyName = lecture['facultyName'] ?? '';
                    final String startTime = lecture['startTime'] ?? '';
                    final String endTime = lecture['endTime'] ?? '';
                    final String subjectType = lecture['subjectType'] ?? '';
                    final String venue = lecture['venue'] ?? '';

                    final bool isBreak = subjectType == 'Break';
                    final bool isPractical = subjectType == 'Practical';

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      color: isBreak ? Colors.grey.shade200 : null,
                      child: ListTile(
                        title: Text(
                          subjectName,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontStyle: isBreak
                                ? FontStyle.italic
                                : FontStyle.normal,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (!isBreak && facultyName.isNotEmpty)
                              Text('Faculty: $facultyName'),

                            Text('Time: $startTime - $endTime'),

                            if (!isBreak && venue.isNotEmpty)
                              Text('Venue: $venue'),
                          ],
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: isBreak
                                ? Colors.grey.shade300
                                : isPractical
                                ? Colors.orange.shade100
                                : Colors.green.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            subjectType,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
