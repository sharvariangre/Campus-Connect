import 'package:flutter/material.dart';
import '../models/group_model.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

class GroupTile extends StatelessWidget {
  final ClassGroup group;
  final VoidCallback onTap;

  const GroupTile({super.key, required this.group, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        leading: const CircleAvatar(child: Icon(Icons.school)),
        title: Text(group.course, style: AppTextStyles.subHeading),
        subtitle: Text(
          '${group.department} • ${group.academicYear}',
          style: AppTextStyles.caption,
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
