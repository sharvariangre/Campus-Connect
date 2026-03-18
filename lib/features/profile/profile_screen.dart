import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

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
  Map<String, dynamic>? profileData;

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  Future<void> _fetchProfile() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final doc = await FirebaseFirestore.instance
          .collection('Students')
          .doc(user.uid)
          .get();

      if (mounted) {
        final data = doc.data();
        print("Fetched profile data: $data");

        setState(() {
          profileData = data;
          isLoading = false;
        });
      }
    } catch (e) {
      print("Fetch profile error: $e");
      if (mounted) setState(() => isLoading = false);
    }
  }

  Widget _buildProfileImage() {
    return const CircleAvatar(
      radius: 50,
      backgroundColor: Colors.blueAccent,
      child: Icon(Icons.person, size: 50, color: Colors.white),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile"), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: AppSpacing.lg),

              if (isLoading)
                const ShimmerCard(height: 140)
              else
                Column(
                  children: [
                    _buildProfileImage(),

                    const SizedBox(height: AppSpacing.md),

                    Text(
                      profileData?['name'] ?? '',
                      style: AppTextStyles.heading,
                    ),

                    const SizedBox(height: AppSpacing.xs),

                    Text(
                      profileData?['email'] ?? '',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),

              const SizedBox(height: AppSpacing.lg),
              const Divider(),
              const SizedBox(height: AppSpacing.sm),

              if (!isLoading && profileData == null)
                const Padding(
                  padding: EdgeInsets.only(top: AppSpacing.lg),
                  child: Text(
                    'Profile data not available',
                    style: AppTextStyles.caption,
                  ),
                ),

              if (!isLoading && profileData != null) ...[
                _infoTile(
                  icon: Icons.confirmation_number,
                  title: 'Roll Number',
                  value: profileData?['rollNo'],
                ),
                _infoTile(
                  icon: Icons.school,
                  title: 'Department',
                  value: profileData?['department'],
                ),
                _infoTile(
                  icon: Icons.class_,
                  title: 'Year',
                  value: profileData?['year'],
                ),
                _infoTile(
                  icon: Icons.layers,
                  title: 'Semester',
                  value: profileData?['semester'],
                ),
                _infoTile(
                  icon: Icons.layers,
                  title: 'Age',
                  value: profileData?['age'],
                ),
              ],

              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoTile({
    required IconData icon,
    required String title,
    String? value,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(value ?? '-'),
    );
  }
}
