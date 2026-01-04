import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/shimmer_card.dart';
import '../../core/widgets/empty_state.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});
  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  bool isLoading = true;
  final Map<String, double> attendanceData = {
    "Data Science": 0.85,
    "Cloud Computing": 0.78,
    "Ethical Hacking": 0.74,
    "Cyber Law": 0.90,
  };
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => isLoading = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Attendance"), centerTitle: true),
      body: Builder(
        builder: (_) {
          if (isLoading) {
            return const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: ShimmerCard(height: 180),
            );
          }
          if (attendanceData.isEmpty) {
            return const EmptyState(
              icon: Icons.bar_chart_outlined,
              title: "No attendance data",
              subtitle: "Attendance will appear once marked",
            );
          }
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: const [
                        Text(
                          "Overall Attendance",
                          style: AppTextStyles.subHeading,
                        ),
                        SizedBox(height: AppSpacing.sm),
                        Text(
                          "82%",
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const Text(
                    "Subject-wise Attendance",
                    style: AppTextStyles.heading,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ...attendanceData.entries.map(
                    (entry) => _attendanceRow(entry.key, entry.value),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _attendanceRow(String subject, double value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(subject, style: AppTextStyles.body),
          const SizedBox(height: AppSpacing.xs),
          LinearProgressIndicator(
            value: value,
            minHeight: 16,
            backgroundColor: Colors.grey.shade300,
            color: value >= 0.75 ? Colors.green : Colors.red,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text("${(value * 100).toInt()}%", style: AppTextStyles.caption),
        ],
      ),
    );
  }
}
