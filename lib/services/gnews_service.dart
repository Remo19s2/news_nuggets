import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_nuggets/models/news_article.dart';

class GNewsService {
  static const String _baseUrl = 'https://gnews.io/api/v4';
  static const String _apiKey = 'fc9edc8f053136640345a07e4c1e8bf8';

  Future<List<NewsArticle>> fetchTopHeadlines() async {
    final url = Uri.parse('$_baseUrl/top-headlines?category=general&lang=en&country=us&max=10&apikey=$_apiKey');
    return _getArticles(url);
  }

  Future<List<NewsArticle>> fetchByCategory(String category) async {
    final url = Uri.parse('$_baseUrl/top-headlines?category=${category.toLowerCase()}&lang=en&country=us&max=10&apikey=$_apiKey');
    return _getArticles(url);
  }

  Future<List<NewsArticle>> searchNews(String query) async {
    final url = Uri.parse('$_baseUrl/search?q=$query&lang=en&country=us&max=10&apikey=$_apiKey');
    return _getArticles(url);
  }

  Future<List<NewsArticle>> _getArticles(Uri url) async {
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List articlesJson = data['articles'];
        return articlesJson.map((json) => NewsArticle.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load news: $e');
    }
  }
}
