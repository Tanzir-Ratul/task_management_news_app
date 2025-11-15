import '../../data/models/news_article_model.dart';
import '../../data/providers/news_api_provider.dart';

class NewsRepository {
  final NewsApiProvider _newsApiProvider = NewsApiProvider();

  Future<List<NewsArticle>> getTopHeadlines() {
    return _newsApiProvider.getTopHeadlines();
  }
}
