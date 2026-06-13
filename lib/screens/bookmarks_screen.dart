import 'package:flutter/material.dart';
import 'package:news_nuggets/widgets/empty_state.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookmarks'),
      ),
      body: const EmptyState(
        icon: Icons.bookmark_border,
        message: 'No saved articles yet',
      ),
    );
  }
}
