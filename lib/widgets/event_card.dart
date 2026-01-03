import 'package:flutter/material.dart';
import '../models/event_model.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

class EventCard extends StatelessWidget {
  final Event event;

  const EventCard({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.lg),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Image.network(
            event.imageUrl,
            height: 160,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(event.title, style: AppTextStyles.subHeading),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  event.description,
                  style: AppTextStyles.body,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.sm),

                // Date & Time
                Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 14),
                    const SizedBox(width: AppSpacing.xs),
                    Text(event.date, style: AppTextStyles.caption),
                    const SizedBox(width: AppSpacing.md),
                    const Icon(Icons.access_time, size: 14),
                    const SizedBox(width: AppSpacing.xs),
                    Text(event.time, style: AppTextStyles.caption),
                  ],
                ),

                const SizedBox(height: AppSpacing.xs),

                // Venue
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 14),
                    const SizedBox(width: AppSpacing.xs),
                    Text(event.venue, style: AppTextStyles.caption),
                  ],
                ),

                const SizedBox(height: AppSpacing.md),

                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Registered successfully"),
                        ),
                      );
                    },
                    child: const Text("Register"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
