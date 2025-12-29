import 'package:flutter/material.dart';
import '../../models/group_model.dart';

class GroupDetailScreen extends StatelessWidget {
  final ClassGroup group;

  const GroupDetailScreen({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(group.course)),
      body: const Center(
        child: Text(
          "Class content will appear here",
          style: TextStyle(color: Colors.grey),
        ),
      ),
    );
  }
}
