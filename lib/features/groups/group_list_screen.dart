import 'package:flutter/material.dart';
import '../groups/groups_screen.dart';

class GroupListScreen extends StatelessWidget {
  const GroupListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Class Groups')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const CircleAvatar(child: Icon(Icons.group)),
            title: const Text('Campus Connect – Official'),
            subtitle: const Text('Faculty announcements & notes'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CampusGroupScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}
