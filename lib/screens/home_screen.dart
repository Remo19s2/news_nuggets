import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:news_nuggets/widgets/category_chip.dart';
import 'package:news_nuggets/widgets/news_card.dart';
import 'package:news_nuggets/screens/shorts_screen.dart';
import 'package:news_nuggets/screens/search_screen.dart';
import 'package:news_nuggets/providers/news_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = const [
    'General',
    'Technology',
    'Sports',
    'Business',
    'Science',
    'Health'
  ];
  String selectedCategory = 'General';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NewsProvider>().fetchTopHeadlines();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News Nuggets'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const SearchScreen()),
              );
            },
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
                final category = categories[index];
                return CategoryChip(
                  label: category,
                  isSelected: selectedCategory == category,
                  onSelected: () {
                    setState(() {
                      selectedCategory = category;
                    });
                    if (category == 'General') {
                      context.read<NewsProvider>().fetchTopHeadlines();
                    } else {
                      context.read<NewsProvider>().fetchByCategory(category);
                    }
                  },
                );
              },
            ),
          ),
          Expanded(
            child: Consumer<NewsProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (provider.error != null) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Error: ${provider.error}'),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            if (selectedCategory == 'General') {
                              provider.fetchTopHeadlines();
                            } else {
                              provider.fetchByCategory(selectedCategory);
                            }
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }
                if (provider.articles.isEmpty) {
                  return const Center(child: Text('No news found.'));
                }
                return ListView.builder(
                  itemCount: provider.articles.length,
                  itemBuilder: (context, index) {
                    return NewsCard(article: provider.articles[index]);
                  },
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
