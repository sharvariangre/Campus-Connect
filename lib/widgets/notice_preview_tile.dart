import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/notice_model.dart';
import '../core/theme/app_text_styles.dart';

class NoticePreviewTile extends StatelessWidget {
  final Notices notice;
  final VoidCallback onTap;

  const NoticePreviewTile({
    super.key,
    required this.notice,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        notice.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.body,
      ),
      subtitle: Text(
        DateFormat('dd MMM yyyy').format(notice.createdAt.toDate()),
        style: AppTextStyles.caption,
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
