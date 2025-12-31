import 'package:flutter/material.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Attendance"), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: const [
                    Text(
                      "Overall Attendance",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 10),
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

              const SizedBox(height: 24),

              const Text(
                "Subject-wise Attendance",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 12),

              _attendanceRow("Data Science", 0.85),
              _attendanceRow("Cloud Computing", 0.78),
              _attendanceRow("Ethical Hacking", 0.74),
              _attendanceRow("Cyber Law", 0.90),
            ],
          ),
        ),
      ),
    );
  }

  Widget _attendanceRow(String subject, double value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(subject),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: value,
            minHeight: 16,
            backgroundColor: Colors.grey.shade300,
            color: value >= 0.75 ? Colors.green : Colors.red,
          ),
          const SizedBox(height: 4),
          Text("${(value * 100).toInt()}%"),
        ],
      ),
    );
  }
}
