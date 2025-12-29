import 'package:flutter/material.dart';
import '../../models/group_model.dart';
import '../../data/dummy_group_messages.dart';
import '../../data/dummy_group_notes.dart';
import '../../widgets/group_message_tile.dart';
import '../../widgets/group_note_tile.dart';

class GroupDetailScreen extends StatelessWidget {
  final ClassGroup group;

  const GroupDetailScreen({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(group.course)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Messages",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            ...dummyGroupMessages
                .map((msg) => GroupMessageTile(message: msg))
                .toList(),

            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Notes",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            ...dummyGroupNotes
                .map((note) => GroupNoteTile(note: note))
                .toList(),
          ],
        ),
      ),
    );
  }
}
