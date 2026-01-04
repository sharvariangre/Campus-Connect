import 'package:flutter/material.dart';
import '../data/dummy_notices.dart';
import '../widgets/notice_card.dart';
import '../../core/widgets/shimmer_card.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/constants/app_spacing.dart';

class NoticeBoardScreen extends StatefulWidget {
  const NoticeBoardScreen({super.key});

  @override
  State<NoticeBoardScreen> createState() => _NoticeBoardScreenState();
}

class _NoticeBoardScreenState extends State<NoticeBoardScreen> {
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
      appBar: AppBar(title: const Text("Notices")),
      body: Builder(
        builder: (_) {
          // 1️⃣ LOADING
          if (isLoading) {
            return ListView(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              children: const [
                ShimmerCard(height: 90),
                ShimmerCard(height: 90),
                ShimmerCard(height: 90),
              ],
            );
          }

          // 2️⃣ EMPTY
          if (dummyNotices.isEmpty) {
            return const EmptyState(
              icon: Icons.notifications_none,
              title: "No notices yet",
              subtitle: "College notices will appear here",
            );
          }

          // 3️⃣ CONTENT
          return ListView.builder(
            padding: const EdgeInsets.only(bottom: AppSpacing.lg),
            itemCount: dummyNotices.length,
            itemBuilder: (context, index) {
              return NoticeCard(notice: dummyNotices[index]);
            },
          );
        },
      ),
    );
  }
}
