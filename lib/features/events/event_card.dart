import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/event_model.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';

class EventCard extends StatelessWidget {
  final Events event;
  final bool isRegistered;
  final VoidCallback? onRegister;

  const EventCard({
    super.key,
    required this.event,
    required this.isRegistered,
    this.onRegister,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final formattedDate = DateFormat('dd MMM yyyy').format(event.dateTime);
    final formattedTime = DateFormat('hh:mm a').format(event.dateTime);

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.lg),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                event.name.isNotEmpty ? event.name : 'Untitled Event',
                style: AppTextStyles.subHeading,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: AppSpacing.sm),

              Text(
                event.description.isNotEmpty
                    ? event.description
                    : 'No description available',
                style: AppTextStyles.body,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: AppSpacing.sm),

              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 14),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    '$formattedDate • $formattedTime',
                    style: AppTextStyles.caption,
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.xs),

              Row(
                children: [
                  const Icon(Icons.location_on, size: 14),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      event.venue.isNotEmpty
                          ? event.venue
                          : 'Venue not specified',
                      style: AppTextStyles.caption,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.md),

              Align(
                alignment: Alignment.centerRight,
                child: isRegistered
                    ? const Chip(label: Text('Registered'))
                    : onRegister != null
                    ? ElevatedButton(
                        onPressed: onRegister,
                        child: const Text('Register'),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
