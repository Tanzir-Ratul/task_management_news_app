import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_article_model.dart';

class NewsApiProvider {
  final String _apiKey = 'c9f184bfe42d40319253edd00e7d4b41'; // User provided API key
  final String _baseUrl = 'https://newsapi.org/v2';

  Future<List<NewsArticle>> getTopHeadlines() async {
    final response = await http.get(
      Uri.parse('$_baseUrl/top-headlines?country=us&apiKey=$_apiKey'),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> articlesJson = data['articles'];
      return articlesJson
          .map((json) => NewsArticle.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to load top headlines');
    }
  }
}
