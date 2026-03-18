import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../services/firestore_service.dart';
import '../../models/event_model.dart';
import '../events/event_card.dart';
import '../../core/widgets/shimmer_card.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/constants/app_spacing.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  final String? userId = FirebaseAuth.instance.currentUser?.uid;
  Set<String> registeredEventIds = {};

  @override
  void initState() {
    super.initState();
    _loadRegistrations();
  }

  Future<void> _loadRegistrations() async {
    if (userId == null) return;

    final snapshot = await FirebaseFirestore.instance
        .collection('event_registrations')
        .where('studentId', isEqualTo: userId)
        .get();

    setState(() {
      registeredEventIds = snapshot.docs
          .map((doc) => doc['eventId'] as String)
          .toSet();
    });
  }

  Future<void> _registerForEvent(String eventId) async {
    if (userId == null) return;

    final shouldRegister = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Registration'),
        content: const Text(
          'Are you sure you want to register for this event?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );

    if (shouldRegister != true) return;

    await FirebaseFirestore.instance
        .collection('event_registrations')
        .doc('${eventId}_$userId')
        .set({
          'eventId': eventId,
          'studentId': userId,
          'registeredAt': FieldValue.serverTimestamp(),
        });

    setState(() {
      registeredEventIds.add(eventId);
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Registered successfully')));
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Events"),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(56),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: TabBar(
                  indicator: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerColor: Colors.transparent,
                  labelColor: Colors.white,
                  unselectedLabelColor: Theme.of(
                    context,
                  ).colorScheme.onSurfaceVariant,
                  labelStyle: const TextStyle(fontWeight: FontWeight.w600),
                  tabs: const [
                    Tab(text: 'All Events'),
                    Tab(text: 'My Events'),
                  ],
                ),
              ),
            ),
          ),
        ),
        body: StreamBuilder<List<Events>>(
          stream: FirestoreService().getEvents(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return ListView(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                children: const [
                  ShimmerCard(height: 220),
                  ShimmerCard(height: 220),
                ],
              );
            }

            if (snapshot.hasError) {
              return const Center(child: Text("Something went wrong"));
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const EmptyState(
                icon: Icons.event_busy,
                title: "No upcoming events",
                subtitle: "Check back later for college events",
              );
            }

            final events = snapshot.data!;

            final myEvents = events
                .where((event) => registeredEventIds.contains(event.id))
                .toList();

            return TabBarView(
              children: [
                ListView.builder(
                  padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                  itemCount: events.length,
                  itemBuilder: (context, index) {
                    final event = events[index];
                    final isRegistered = registeredEventIds.contains(event.id);

                    return EventCard(
                      event: event,
                      isRegistered: isRegistered,
                      onRegister: () => _registerForEvent(event.id),
                    );
                  },
                ),

                myEvents.isEmpty
                    ? const EmptyState(
                        icon: Icons.event_available,
                        title: "No registered events",
                        subtitle: "You have not registered for any events yet",
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                        itemCount: myEvents.length,
                        itemBuilder: (context, index) {
                          final event = myEvents[index];

                          return EventCard(
                            event: event,
                            isRegistered: true,
                            onRegister: null,
                          );
                        },
                      ),
              ],
            );
          },
        ),
      ),
    );
  }
}
