import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:news_nuggets/providers/news_provider.dart';
import 'package:news_nuggets/providers/bookmark_provider.dart';
import 'package:news_nuggets/models/news_article.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

class ShortsScreen extends StatelessWidget {
  const ShortsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Consumer<NewsProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.error != null) {
            return Center(child: Text('Error: ${provider.error}', style: const TextStyle(color: Colors.white)));
          }
          if (provider.articles.isEmpty) {
            return const Center(child: Text('No news found.', style: TextStyle(color: Colors.white)));
          }
          return PageView.builder(
            scrollDirection: Axis.vertical,
            itemCount: provider.articles.length,
            physics: const ClampingScrollPhysics(),
            allowImplicitScrolling: true,
            itemBuilder: (context, index) {
              return ShortsItem(article: provider.articles[index]);
            },
          );
        },
      ),
    );
  }
}

class ShortsItem extends StatelessWidget {
  final NewsArticle article;

  const ShortsItem({super.key, required this.article});

  Future<void> _launchUrl() async {
    final Uri url = Uri.parse(article.url);
    if (!await launchUrl(url)) {
      throw Exception('Could not launch ${article.url}');
    }
  }

  void _shareArticle() {
    Share.share('${article.title}\n\nRead more at: ${article.url}');
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Image
        if (article.image != null)
          CachedNetworkImage(
            imageUrl: article.image!,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              color: Colors.grey[900],
              child: const Center(child: CircularProgressIndicator()),
            ),
            errorWidget: (context, url, error) => Container(
              color: Colors.grey[900],
              child: const Icon(Icons.broken_image, size: 100, color: Colors.white24),
            ),
          )
        else
          Container(
            color: Colors.grey[900],
            child: const Center(
              child: Icon(Icons.image, size: 100, color: Colors.white24),
            ),
          ),
        // Gradient overlay for text readability
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withAlpha(200),
              ],
            ),
          ),
        ),
        // Content
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      article.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      article.description,
                      style: const TextStyle(color: Colors.white70, fontSize: 16),
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 16),
                    InkWell(
                      onTap: _launchUrl,
                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 12,
                            backgroundColor: Colors.white24,
                            child: Icon(Icons.source, size: 12, color: Colors.white),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              article.source.name,
                              style: const TextStyle(
                                  color: Colors.white, fontWeight: FontWeight.bold),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            '• Read more',
                            style: TextStyle(color: Colors.blueAccent),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Consumer<BookmarkProvider>(
                    builder: (context, provider, child) {
                      final isLiked = provider.isLiked(article.url);
                      return Column(
                        children: [
                          IconButton(
                            onPressed: () => provider.toggleLike(article.url),
                            icon: Icon(
                              isLiked ? Icons.favorite : Icons.favorite_border,
                              color: isLiked ? Colors.red : Colors.white,
                              size: 32,
                            ),
                          ),
                          const Text('Like', style: TextStyle(color: Colors.white, fontSize: 12)),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  Consumer<BookmarkProvider>(
                    builder: (context, provider, child) {
                      final isBookmarked = provider.isBookmarked(article);
                      return Column(
                        children: [
                          IconButton(
                            onPressed: () => provider.toggleBookmark(article),
                            icon: Icon(
                              isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                              color: isBookmarked ? Colors.blue : Colors.white,
                              size: 32,
                            ),
                          ),
                          const Text('Save', style: TextStyle(color: Colors.white, fontSize: 12)),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  Column(
                    children: [
                      IconButton(
                        onPressed: _shareArticle,
                        icon: const Icon(Icons.share, color: Colors.white, size: 32),
                      ),
                      const Text('Share', style: TextStyle(color: Colors.white, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ],
          ),
        ),
        // Back Button
        Positioned(
          top: 40,
          left: 16,
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ],
    );
  }
}
