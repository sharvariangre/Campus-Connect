import 'package:flutter/material.dart';
import '../notices/notice_card.dart';
import '../../../core/widgets/shimmer_card.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/constants/app_spacing.dart';
import '../../services/firestore_service.dart';
import '../../models/notice_model.dart';

final FirestoreService _firestoreService = FirestoreService();

class NoticeBoardScreen extends StatelessWidget {
  const NoticeBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notices")),
      body: StreamBuilder<List<Notices>>(
        stream: _firestoreService.getNotices(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return ListView(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              children: const [
                ShimmerCard(height: 90),
                ShimmerCard(height: 90),
                ShimmerCard(height: 90),
              ],
            );
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Something went wrong"));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const EmptyState(
              icon: Icons.notifications_none,
              title: "No notices yet",
              subtitle: "College notices will appear here",
            );
          }

          final notices = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.only(bottom: AppSpacing.lg),
            itemCount: notices.length,
            itemBuilder: (context, index) {
              return NoticeCard(notice: notices[index]);
            },
          );
        },
      ),
    );
  }
}
