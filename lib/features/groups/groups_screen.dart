import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../models/campus_post.dart';
import '../../widgets/message_bubble.dart';
import '../groups/note_bubble.dart';
import '../faculty/groups/faculty_post_screen.dart';

class CampusGroupScreen extends StatelessWidget {
  const CampusGroupScreen({super.key});

  Future<bool> _isFaculty() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return false;

    final doc = await FirebaseFirestore.instance
        .collection('faculty')
        .doc(user.uid)
        .get();

    return doc.exists;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _isFaculty(),
      builder: (context, roleSnapshot) {
        final isFaculty = roleSnapshot.data ?? false;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Campus Connect – Official'),
            bottom: const PreferredSize(
              preferredSize: Size.fromHeight(20),
              child: Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(
                  'Faculty announcements & notes',
                  style: TextStyle(fontSize: 12, color: Colors.white70),
                ),
              ),
            ),
          ),

          floatingActionButton: isFaculty
              ? FloatingActionButton(
                  child: const Icon(Icons.add),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const FacultyPostScreen(),
                      ),
                    );
                  },
                )
              : null,

          body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
            stream: FirebaseFirestore.instance
                .collection('campus_group')
                .doc('main')
                .collection('posts')
                .orderBy('createdAt', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return const Center(child: Text('No announcements yet'));
              }

              final posts = snapshot.data!.docs
                  .map((doc) => CampusPost.fromFirestore(doc))
                  .toList();

              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  final post = posts[index];

                  return post.type == 'note'
                      ? NoteBubble(post: post)
                      : MessageBubble(post: post);
                },
              );
            },
          ),
        );
      },
    );
  }
}
