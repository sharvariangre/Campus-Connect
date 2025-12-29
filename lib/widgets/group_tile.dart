import 'package:flutter/material.dart';
import '../models/group_model.dart';

class GroupTile extends StatelessWidget {
  final ClassGroup group;
  final VoidCallback onTap;

  const GroupTile({super.key, required this.group, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(child: Icon(Icons.school)),
      title: Text(group.course),
      subtitle: Text('${group.department} • ${group.academicYear}'),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
