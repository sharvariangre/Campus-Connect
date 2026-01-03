import 'package:flutter/material.dart';
import '../models/group_note_model.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

class GroupNoteTile extends StatelessWidget {
  final GroupNote note;

  const GroupNoteTile({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        leading: const Icon(Icons.picture_as_pdf),
        title: Text(note.title, style: AppTextStyles.subHeading),
        subtitle: Text(
          '${note.subject} • ${note.uploadedBy}',
          style: AppTextStyles.caption,
        ),
        trailing: Text(note.date, style: AppTextStyles.caption),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Opening note (feature coming soon)')),
          );
        },
      ),
    );
  }
}
