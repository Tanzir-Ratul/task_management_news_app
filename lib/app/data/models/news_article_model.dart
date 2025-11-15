class NewsArticle {
  final String? title;
  final String? description;
  final String? urlToImage;
  final String? url;
  final String? sourceName;
  final DateTime? publishedAt;

  NewsArticle({
    this.title,
    this.description,
    this.urlToImage,
    this.url,
    this.sourceName,
    this.publishedAt,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      title: json['title'],
      description: json['description'],
      urlToImage: json['urlToImage'],
      url: json['url'],
      sourceName: json['source'] != null ? json['source']['name'] : null,
      publishedAt: json['publishedAt'] != null
          ? DateTime.parse(json['publishedAt'])
          : null,
    );
  }
}
