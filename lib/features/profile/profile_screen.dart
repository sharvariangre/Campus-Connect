import 'package:flutter/material.dart';
import '../schedule/schedule_screen.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/shimmer_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) setState(() => isLoading = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: AppSpacing.lg),

            // PROFILE HEADER (only shimmer here)
            if (isLoading)
              const ShimmerCard(height: 140)
            else
              Column(
                children: const [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.blueAccent,
                    child: Icon(Icons.person, size: 50, color: Colors.white),
                  ),
                  SizedBox(height: AppSpacing.md),
                  Text("Sharvari", style: AppTextStyles.heading),
                  SizedBox(height: AppSpacing.xs),
                  Text("TY BSc Computer Science", style: AppTextStyles.caption),
                ],
              ),

            const SizedBox(height: AppSpacing.lg),
            const Divider(),
            const SizedBox(height: AppSpacing.sm),

            // DETAILS (no shimmer needed)
            const ListTile(
              leading: Icon(Icons.email),
              title: Text("Email"),
              subtitle: Text("sharvari@college.edu.in"),
            ),
            const ListTile(
              leading: Icon(Icons.school),
              title: Text("Department"),
              subtitle: Text("Computer Science"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ScheduleScreen()),
                );
              },
              child: const Text("Open Schedule (Temp)"),
            ),

            const Spacer(),

            // LOGOUT (never shimmer)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Logout functionality coming soon"),
                    ),
                  );
                },
                child: const Text("Logout"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
