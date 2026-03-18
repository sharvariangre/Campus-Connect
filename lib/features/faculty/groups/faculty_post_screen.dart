import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FacultyPostScreen extends StatefulWidget {
  const FacultyPostScreen({super.key});

  @override
  State<FacultyPostScreen> createState() => _FacultyPostScreenState();
}

class _FacultyPostScreenState extends State<FacultyPostScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isPosting = false;

  Future<String> _getFacultyName(String uid) async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('faculty')
          .doc(uid)
          .get();

      if (!doc.exists) return 'Faculty';

      final data = doc.data();
      if (data == null) return 'Faculty';

      return data['name']?.toString() ?? 'Faculty';
    } catch (_) {
      return 'Faculty';
    }
  }

  Future<void> _postAnnouncement() async {
    final text = _controller.text.trim();

    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Announcement cannot be empty')),
      );
      return;
    }

    if (_isPosting) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    setState(() => _isPosting = true);

    try {
      final facultyName = await _getFacultyName(user.uid);

      await FirebaseFirestore.instance
          .collection('campus_group')
          .doc('main')
          .collection('posts')
          .add({
            'type': 'message',
            'text': text,
            'facultyName': facultyName,
            'facultyId': user.uid,
            'createdAt': FieldValue.serverTimestamp(),
            'fileUrl': null,
          });

      if (!mounted) return;

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Announcement posted successfully')),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to post announcement')),
      );
    } finally {
      _controller.clear();
      if (mounted) {
        setState(() => _isPosting = false);
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Post Announcement')),

      floatingActionButton: FloatingActionButton(
        onPressed: _isPosting ? null : _postAnnouncement,
        child: const Icon(Icons.add),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: _controller,
                maxLines: 5,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: 'Write announcement...',
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _isPosting ? null : _postAnnouncement,
                  child: _isPosting
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Post Announcement'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
