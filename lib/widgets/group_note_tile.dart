import 'package:flutter/material.dart';
import '../models/group_note_model.dart';

class GroupNoteTile extends StatelessWidget {
  final GroupNote note;

  const GroupNoteTile({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.picture_as_pdf),
      title: Text(note.title),
      subtitle: Text('${note.subject} • ${note.uploadedBy}'),
      trailing: Text(note.date, style: const TextStyle(fontSize: 12)),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Opening note (feature coming soon)')),
        );
      },
    );
  }
}
