import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FacultyScheduleScreen extends StatefulWidget {
  const FacultyScheduleScreen({super.key});

  @override
  State<FacultyScheduleScreen> createState() => _FacultyScheduleScreenState();
}

class _FacultyScheduleScreenState extends State<FacultyScheduleScreen> {
  String selectedDay = 'mon';

  final String scheduleDocId = '6W3d38WSV54SDJqkWeSL';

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
      appBar: AppBar(title: const Text('Faculty Schedule')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openLectureDialog(),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Wrap(
              spacing: 8,
              alignment: WrapAlignment.center,
              children: days.map((day) {
                final isSelected = selectedDay == day['key'];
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

          Expanded(
            child: StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('schedules')
                  .doc(scheduleDocId)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final data = snapshot.data!.data() as Map<String, dynamic>;
                final List lectures = List.from(data[selectedDay] ?? []);

                if (lectures.isEmpty) {
                  return const Center(child: Text('No lectures'));
                }

                return ListView.builder(
                  itemCount: lectures.length,
                  itemBuilder: (context, index) {
                    final lecture = lectures[index] as Map<String, dynamic>;

                    return Card(
                      margin: const EdgeInsets.all(12),
                      child: ListTile(
                        title: Text(
                          lecture['subjectName'],
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          '${lecture['startTime']} - ${lecture['endTime']}'
                          ' | ${lecture['subjectType']}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () => _openLectureDialog(
                                existingLecture: lecture,
                                index: index,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () => _deleteLecture(lectures, index),
                            ),
                          ],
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

  void _openLectureDialog({Map<String, dynamic>? existingLecture, int? index}) {
    final subjectController = TextEditingController(
      text: existingLecture?['subjectName'] ?? '',
    );
    final facultyController = TextEditingController(
      text: existingLecture?['facultyName'] ?? '',
    );
    final startController = TextEditingController(
      text: existingLecture?['startTime'] ?? '',
    );
    final endController = TextEditingController(
      text: existingLecture?['endTime'] ?? '',
    );
    final venueController = TextEditingController(
      text: existingLecture?['venue'] ?? '',
    );

    String subjectType = existingLecture?['subjectType'] ?? 'Regular';

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(existingLecture == null ? 'Add Lecture' : 'Edit Lecture'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: subjectController,
                  decoration: const InputDecoration(labelText: 'Subject'),
                ),
                TextField(
                  controller: facultyController,
                  decoration: const InputDecoration(labelText: 'Faculty'),
                ),
                TextField(
                  controller: startController,
                  decoration: const InputDecoration(labelText: 'Start Time'),
                ),
                TextField(
                  controller: endController,
                  decoration: const InputDecoration(labelText: 'End Time'),
                ),
                TextField(
                  controller: venueController,
                  decoration: const InputDecoration(labelText: 'Venue'),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: subjectType,
                  items: const [
                    DropdownMenuItem(value: 'Regular', child: Text('Regular')),
                    DropdownMenuItem(
                      value: 'Practical',
                      child: Text('Practical'),
                    ),
                    DropdownMenuItem(value: 'Break', child: Text('Break')),
                  ],
                  onChanged: (value) {
                    subjectType = value!;
                  },
                  decoration: const InputDecoration(labelText: 'Type'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final newLecture = {
                  'subjectName': subjectController.text,
                  'facultyName': subjectType == 'Break'
                      ? ''
                      : facultyController.text,
                  'startTime': startController.text,
                  'endTime': endController.text,
                  'venue': subjectType == 'Break' ? '' : venueController.text,
                  'subjectType': subjectType,
                };

                final docRef = FirebaseFirestore.instance
                    .collection('schedules')
                    .doc(scheduleDocId);

                final snapshot = await docRef.get();
                final data = snapshot.data() as Map<String, dynamic>;
                final List lectures = List.from(data[selectedDay] ?? []);

                if (index == null) {
                  lectures.add(newLecture);
                } else {
                  lectures[index] = newLecture;
                }

                await docRef.update({selectedDay: lectures});
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _deleteLecture(List lectures, int index) async {
    lectures.removeAt(index);

    await FirebaseFirestore.instance
        .collection('schedules')
        .doc(scheduleDocId)
        .update({selectedDay: lectures});
  }
}
