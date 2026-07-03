import 'package:flutter/material.dart';
import 'package:news_nuggets/models/news_article.dart';
import 'package:news_nuggets/services/gnews_service.dart';

class NewsProvider with ChangeNotifier {
  final GNewsService _newsService = GNewsService();
  
  List<NewsArticle> _articles = [];
  bool _isLoading = false;
  String? _error;

  List<NewsArticle> get articles => _articles;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchTopHeadlines() async {
    _setLoading(true);
    _error = null;
    try {
      final fetchedArticles = await _newsService.fetchTopHeadlines();
      _articles = _filterDuplicates(fetchedArticles);
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> fetchByCategory(String category) async {
    _setLoading(true);
    _error = null;
    try {
      final fetchedArticles = await _newsService.fetchByCategory(category);
      _articles = _filterDuplicates(fetchedArticles);
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> searchNews(String query) async {
    if (query.isEmpty) return;
    _setLoading(true);
    _error = null;
    try {
      final fetchedArticles = await _newsService.searchNews(query);
      _articles = _filterDuplicates(fetchedArticles);
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  List<NewsArticle> _filterDuplicates(List<NewsArticle> articles) {
    final seenUrls = <String>{};
    final seenTitles = <String>{};
    final uniqueArticles = <NewsArticle>[];

    for (final article in articles) {
      final titleLower = article.title.toLowerCase().trim();
      if (article.url.isNotEmpty && article.title.isNotEmpty) {
        if (!seenUrls.contains(article.url) && !seenTitles.contains(titleLower)) {
          seenUrls.add(article.url);
          seenTitles.add(titleLower);
          uniqueArticles.add(article);
        }
      } else {
        uniqueArticles.add(article);
      }
    }
    return uniqueArticles;
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
