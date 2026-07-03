import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:news_nuggets/models/news_article.dart';

class BookmarkProvider with ChangeNotifier {
  List<NewsArticle> _bookmarks = [];
  Set<String> _likedUrls = {};
  
  List<NewsArticle> get bookmarks => _bookmarks;
  
  BookmarkProvider() {
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Load Bookmarks
    final bookmarksJson = prefs.getStringList('bookmarks') ?? [];
    _bookmarks = bookmarksJson
        .map((item) => NewsArticle.fromJson(json.decode(item)))
        .toList();
    
    // Load Likes
    final likedUrlsList = prefs.getStringList('liked_urls') ?? [];
    _likedUrls = likedUrlsList.toSet();
    
    notifyListeners();
  }

  bool isBookmarked(NewsArticle article) {
    return _bookmarks.any((item) => item.url == article.url);
  }

  Future<void> toggleBookmark(NewsArticle article) async {
    if (isBookmarked(article)) {
      _bookmarks.removeWhere((item) => item.url == article.url);
    } else {
      _bookmarks.add(article);
    }
    notifyListeners();
    await _saveBookmarksToPrefs();
  }

  Future<void> _saveBookmarksToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final bookmarksJson = _bookmarks
        .map((item) => json.encode(item.toJson()))
        .toList();
    await prefs.setStringList('bookmarks', bookmarksJson);
  }

  bool isLiked(String url) {
    return _likedUrls.contains(url);
  }

  Future<void> toggleLike(String url) async {
    if (_likedUrls.contains(url)) {
      _likedUrls.remove(url);
    } else {
      _likedUrls.add(url);
    }
    notifyListeners();
    await _saveLikesToPrefs();
  }

  Future<void> _saveLikesToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('liked_urls', _likedUrls.toList());
  }
}
