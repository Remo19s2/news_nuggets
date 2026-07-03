class NewsArticle {
  final String title;
  final String description;
  final String content;
  final String url;
  final String? image;
  final DateTime publishedAt;
  final Source source;

  NewsArticle({
    required this.title,
    required this.description,
    required this.content,
    required this.url,
    this.image,
    required this.publishedAt,
    required this.source,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      content: json['content'] ?? '',
      url: json['url'] ?? '',
      image: json['image'],
      publishedAt: DateTime.parse(json['publishedAt']),
      source: Source.fromJson(json['source']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'content': content,
      'url': url,
      'image': image,
      'publishedAt': publishedAt.toIso8601String(),
      'source': source.toJson(),
    };
  }
}

class Source {
  final String name;
  final String url;

  Source({
    required this.name,
    required this.url,
  });

  factory Source.fromJson(Map<String, dynamic> json) {
    return Source(
      name: json['name'] ?? '',
      url: json['url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'url': url,
    };
  }
}
