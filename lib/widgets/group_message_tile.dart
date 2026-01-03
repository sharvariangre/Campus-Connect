import 'package:flutter/material.dart';
import '../models/group_message_model.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

class GroupMessageTile extends StatelessWidget {
  final GroupMessage message;

  const GroupMessageTile({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(message.sender, style: AppTextStyles.subHeading),
          const SizedBox(height: AppSpacing.xs),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(message.subject, style: AppTextStyles.body),
              Text(message.date, style: AppTextStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}
