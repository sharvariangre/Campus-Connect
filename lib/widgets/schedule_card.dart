import 'package:flutter/material.dart';
import '../models/schedule_model.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

class ScheduleCard extends StatelessWidget {
  final ScheduleItem item;

  const ScheduleCard({super.key, required this.item});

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
          Text(item.subject, style: AppTextStyles.subHeading),
          const SizedBox(height: AppSpacing.sm),
          Text(item.time, style: AppTextStyles.body),
          const SizedBox(height: AppSpacing.xs),
          Text('Faculty: ${item.faculty}', style: AppTextStyles.caption),
          Text('Room: ${item.room}', style: AppTextStyles.caption),
        ],
      ),
    );
  }
}
