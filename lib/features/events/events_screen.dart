import 'package:flutter/material.dart';
import '/../data/dummy_events.dart';
import '/../widgets/event_card.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Events")),
      body: dummyEvents.isEmpty
          ? const Center(
              child: Text(
                "No events available",
                style: TextStyle(color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: dummyEvents.length,
              itemBuilder: (context, index) {
                return EventCard(event: dummyEvents[index]);
              },
            ),
    );
  }
}
