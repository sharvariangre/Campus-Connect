import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/theme/app_colors.dart';

class AddNoticeScreen extends StatefulWidget {
  final String? noticeId;
  final String? title;
  final String? description;
  final String? postedBy;

  const AddNoticeScreen({
    super.key,
    this.noticeId,
    this.title,
    this.description,
    this.postedBy,
  });

  @override
  State<AddNoticeScreen> createState() => _AddNoticeScreenState();
}

class _AddNoticeScreenState extends State<AddNoticeScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _titleController;
  late TextEditingController _descController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.title ?? '');
    _descController = TextEditingController(text: widget.description ?? '');
  }

  Future<void> _saveNotice() async {
    if (!_formKey.currentState!.validate()) return;

    final user = FirebaseAuth.instance.currentUser;

    final baseData = {
      'title': _titleController.text.trim(),
      'description': _descController.text.trim(),
    };

    if (widget.noticeId == null) {
      await FirebaseFirestore.instance.collection('Notices').add({
        ...baseData,
        'postedBy': user?.displayName ?? user?.email ?? 'Faculty',
        'createdAt': FieldValue.serverTimestamp(),
      });
    } else {
      await FirebaseFirestore.instance
          .collection('Notices')
          .doc(widget.noticeId)
          .update(baseData);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.noticeId != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Notice' : 'Add Notice'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _descController,
                maxLines: 4,
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: _saveNotice,
                child: Text(isEdit ? 'Update Notice' : 'Create Notice'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
