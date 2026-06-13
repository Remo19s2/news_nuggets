import 'package:flutter/material.dart';
import 'package:news_nuggets/widgets/category_chip.dart';
import 'package:news_nuggets/widgets/news_card.dart';
import 'package:news_nuggets/screens/shorts_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<String> categories = const [
    'Technology',
    'Sports',
    'Business',
    'Science',
    'Health'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News Nuggets'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return CategoryChip(
                  label: categories[index],
                  isSelected: index == 0,
                  onSelected: () {},
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return NewsCard(
                  title: 'Headline for News Article $index',
                  description:
                      'This is a brief two-line summary of the news article to provide context to the users.',
                  source: 'Tech News Daily',
                  imageUrl: '',
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const ShortsScreen()),
          );
        },
        label: const Text('Open Shorts'),
        icon: const Icon(Icons.play_circle_outline),
      ),
    );
  }
}
