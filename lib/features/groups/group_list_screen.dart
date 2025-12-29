import 'package:flutter/material.dart';
import '../../data/dummy_groups.dart';
import '../../widgets/group_tile.dart';
import '../groups/group_detail_screen.dart';

class GroupListScreen extends StatelessWidget {
  const GroupListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Class Group")),
      body: ListView.builder(
        itemCount: dummyGroups.length,
        itemBuilder: (context, index) {
          final group = dummyGroups[index];
          return GroupTile(
            group: group,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => GroupDetailScreen(group: group),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
