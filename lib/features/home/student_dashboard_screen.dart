import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/empty_state.dart';
import '../../services/firestore_service.dart';
import '../../models/notice_model.dart';
import '../../widgets/notice_preview_tile.dart';
import '../notices/notice_board_screen.dart';
import '../schedule/schedule_screen.dart';
import '../faculty/screen/faculty_list_screen.dart';
import '../chatbot/chatbot_screen.dart';
import '../auth/login_screen.dart';
import '../groups/group_list_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final FirestoreService _firestoreService = FirestoreService();
  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return "Good Morning";
    if (hour < 17) return "Good Afternoon";
    return "Good Evening";
  }

  String _todayKey() {
    final weekday = DateTime.now().weekday;
    switch (weekday) {
      case DateTime.monday:
        return 'mon';
      case DateTime.tuesday:
        return 'Tue';
      case DateTime.wednesday:
        return 'Wed';
      case DateTime.thursday:
        return 'Thurs';
      case DateTime.friday:
        return 'fri';
      case DateTime.saturday:
        return 'sat';
      default:
        return '';
    }
  }

  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.md + kBottomNavigationBarHeight,
        ),
        children: [
          FutureBuilder<DocumentSnapshot>(
            future: FirebaseFirestore.instance
                .collection('Students')
                .doc(userId)
                .get(),
            builder: (context, snapshot) {
              final name = snapshot.hasData && snapshot.data!.data() != null
                  ? (snapshot.data!.data() as Map<String, dynamic>)['name']
                  : 'Student';
              return Text(
                "${_greeting()}, $name 👋",
                style: AppTextStyles.heading,
              );
            },
          ),

          const SizedBox(height: AppSpacing.xs),
          const Text("TY BSc Computer Science", style: AppTextStyles.caption),
          const SizedBox(height: AppSpacing.lg),
          StreamBuilder<DocumentSnapshot>(
            stream: FirebaseFirestore.instance
                .collection('schedules')
                .doc('6W3d38WSV54SDJqkWeSL')
                .snapshots(),
            builder: (context, snapshot) {
              final todayKey = _todayKey();
              if (!snapshot.hasData || todayKey.isEmpty) {
                return const _TodayCard(
                  title: "Today",
                  subtitle: "No classes today 🎉",
                );
              }
              final data = snapshot.data!.data() as Map<String, dynamic>;
              final List todayLectures = data[todayKey] ?? [];
              final classCount = todayLectures
                  .where((l) => l['subjectType'] != 'Break')
                  .length;
              final subtitle = classCount == 0
                  ? "No classes today 🎉"
                  : "You have $classCount class${classCount > 1 ? 'es' : ''} today";
              return _TodayCard(title: "Today", subtitle: subtitle);
            },
          ),

          const SizedBox(height: AppSpacing.lg),
          _AttendanceCard(userId: userId),
          const SizedBox(height: AppSpacing.lg),

          const Text("Quick Access", style: AppTextStyles.subHeading),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: [
              _QuickActionCard(
                title: "Schedule",
                icon: Icons.calendar_today,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ScheduleScreen()),
                  );
                },
              ),
              _QuickActionCard(
                title: "Faculty",
                icon: Icons.people_alt,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const FacultyListScreen(),
                    ),
                  );
                },
              ),
              _QuickActionCard(
                title: "AI Chatbot",
                icon: Icons.smart_toy_outlined,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ChatbotScreen()),
                  );
                },
              ),
              _QuickActionCard(
                title: "Class Groups",
                icon: Icons.group,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const GroupListScreen()),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),
          const Text("Latest Notices", style: AppTextStyles.subHeading),
          const SizedBox(height: AppSpacing.sm),
          StreamBuilder<List<Notices>>(
            stream: _firestoreService.getLatestNotices(limit: 3),
            builder: (context, snapshot) {
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const EmptyState(
                  icon: Icons.notifications_off_outlined,
                  title: "No notices yet",
                  subtitle: "Any new announcements will appear here",
                );
              }

              return Column(
                children: snapshot.data!.map((notice) {
                  return NoticePreviewTile(
                    notice: notice,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const NoticeBoardScreen(),
                        ),
                      );
                    },
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TodayCard extends StatelessWidget {
  final String title;
  final String subtitle;
  const _TodayCard({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(Icons.today, size: 32, color: primary),
          const SizedBox(width: AppSpacing.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.subHeading),
              const SizedBox(height: AppSpacing.xs),
              Text(subtitle, style: AppTextStyles.body),
            ],
          ),
        ],
      ),
    );
  }
}

class _AttendanceCard extends StatelessWidget {
  final String userId;
  const _AttendanceCard({required this.userId});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('attendance')
          .where('studentId', isEqualTo: userId)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Text(
              "Attendance: No records yet",
              style: AppTextStyles.body,
            ),
          );
        }

        final records = snapshot.data!.docs;
        final total = records.length;
        final present = records.where((r) => r['status'] == 'present').length;
        final percent = (present / total) * 100;
        final isGood = percent >= 75;

        return Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Overall Attendance", style: AppTextStyles.subHeading),
              const SizedBox(height: AppSpacing.sm),
              Text(
                "${percent.toStringAsFixed(1)}%",
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              LinearProgressIndicator(
                value: percent / 100,
                minHeight: 10,
                color: isGood ? primary : Colors.red,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  const _QuickActionCard({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = (MediaQuery.of(context).size.width - 48) / 2;
    final primary = Theme.of(context).primaryColor;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.lg,
          horizontal: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, size: 30, color: primary),
            const SizedBox(height: AppSpacing.sm),
            Text(title, style: AppTextStyles.body),
          ],
        ),
      ),
    );
  }
}
