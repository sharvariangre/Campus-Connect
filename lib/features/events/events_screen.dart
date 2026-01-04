import 'package:flutter/material.dart';
import '../../data/dummy_events.dart';
import '../../widgets/event_card.dart';
import '../../core/widgets/shimmer_card.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/constants/app_spacing.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => isLoading = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Events")),
      body: Builder(
        builder: (_) {
          // 1️⃣ LOADING
          if (isLoading) {
            return ListView(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              children: const [
                ShimmerCard(height: 220),
                ShimmerCard(height: 220),
              ],
            );
          }

          // 2️⃣ EMPTY
          if (dummyEvents.isEmpty) {
            return const EmptyState(
              icon: Icons.event_busy,
              title: "No upcoming events",
              subtitle: "Check back later for college events",
            );
          }

          // 3️⃣ CONTENT
          return ListView.builder(
            padding: const EdgeInsets.only(bottom: AppSpacing.lg),
            itemCount: dummyEvents.length,
            itemBuilder: (context, index) {
              return EventCard(event: dummyEvents[index]);
            },
          );
        },
      ),
    );
  }
}
