import 'package:flutter/material.dart';
import '../models/notice_model.dart';

class NoticeCard extends StatelessWidget {
  final Notice notice;

  const NoticeCard({super.key, required this.notice});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              notice.title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Text(
              notice.description,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  notice.postedBy,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF241E1E),
                  ),
                ),
                Text(
                  notice.date,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF241E1E),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
