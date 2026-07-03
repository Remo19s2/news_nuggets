import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:news_nuggets/providers/bookmark_provider.dart';
import 'package:news_nuggets/widgets/news_card.dart';
import 'package:news_nuggets/widgets/empty_state.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookmarks'),
      ),
      body: Consumer<BookmarkProvider>(
        builder: (context, provider, child) {
          if (provider.bookmarks.isEmpty) {
            return const EmptyState(
              icon: Icons.bookmark_border,
              message: 'No saved articles yet',
            );
          }
          return ListView.builder(
            itemCount: provider.bookmarks.length,
            itemBuilder: (context, index) {
              final article = provider.bookmarks[index];
              return NewsCard(article: article);
            },
          );
        },
      ),
    );
  }
}
