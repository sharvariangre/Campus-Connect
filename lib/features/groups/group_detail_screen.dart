import 'package:flutter/material.dart';
import '../../models/group_model.dart';
import '../../data/dummy_group_messages.dart';
import '../../data/dummy_group_notes.dart';
import '../../widgets/group_message_tile.dart';
import '../../widgets/group_note_tile.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/shimmer_card.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

class GroupDetailScreen extends StatefulWidget {
  final ClassGroup group;

  const GroupDetailScreen({super.key, required this.group});

  @override
  State<GroupDetailScreen> createState() => _GroupDetailScreenState();
}

class _GroupDetailScreenState extends State<GroupDetailScreen> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.group.course)),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
        children: [
          // ---------------- MESSAGES ----------------
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Text("Messages", style: AppTextStyles.heading),
          ),

          if (isLoading)
            const Column(
              children: [ShimmerCard(), ShimmerCard(), ShimmerCard()],
            )
          else if (dummyGroupMessages.isEmpty)
            const EmptyState(
              icon: Icons.chat_bubble_outline,
              title: "No messages yet",
              subtitle: "Faculty messages will appear here",
            )
          else
            ...dummyGroupMessages
                .map((msg) => GroupMessageTile(message: msg))
                .toList(),

          // ---------------- NOTES ----------------
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Text("Notes", style: AppTextStyles.heading),
          ),

          if (isLoading)
            const Column(
              children: [ShimmerCard(height: 60), ShimmerCard(height: 60)],
            )
          else if (dummyGroupNotes.isEmpty)
            const EmptyState(
              icon: Icons.description_outlined,
              title: "No notes uploaded",
              subtitle: "Study materials will appear here",
            )
          else
            ...dummyGroupNotes
                .map((note) => GroupNoteTile(note: note))
                .toList(),
        ],
      ),
    );
  }
}
