import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/theme/app_colors.dart';
import '../events/faculty_events_screen.dart';
import '../notices/faculty_notices_screen.dart';
import '../attendance/faculty_select_subject_screen.dart';
import '../schedule/faculty_schedule_screen.dart';
import '../profile/faculty_profile_screen.dart';
import '../../groups/group_list_screen.dart';
import '../../auth/login_screen.dart';

class FacultyDashboardScreen extends StatelessWidget {
  const FacultyDashboardScreen({super.key});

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
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FA),
      appBar: AppBar(
        title: const Text('Faculty Dashboard'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle),
            tooltip: 'Profile',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FacultyProfileScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Welcome back 👋',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          const Text(
            'Manage your academic activities',
            style: TextStyle(fontSize: 14, color: Colors.black54),
          ),

          const SizedBox(height: 24),
          _DashboardTile(
            icon: Icons.group,
            title: 'Class Groups',
            subtitle: 'Post announcements & notes',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const GroupListScreen()),
              );
            },
          ),

          _DashboardTile(
            icon: Icons.event,
            title: 'Events',
            subtitle: 'Create & manage college events',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FacultyEventsScreen()),
              );
            },
          ),
          _DashboardTile(
            icon: Icons.campaign,
            title: 'Notices',
            subtitle: 'Post important announcements',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FacultyNoticesScreen()),
              );
            },
          ),

          _DashboardTile(
            icon: Icons.check_circle,
            title: 'Attendance',
            subtitle: 'Mark and view attendance',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const FacultySelectSubjectScreen(),
                ),
              );
            },
          ),

          _DashboardTile(
            icon: Icons.schedule,
            title: 'Schedule',
            subtitle: 'Manage class timetable',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const FacultyScheduleScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _DashboardTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _DashboardTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.primary, size: 26),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.black45,
            ),
          ],
        ),
      ),
    );
  }
}
