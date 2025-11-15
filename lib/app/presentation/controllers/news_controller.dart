import 'package:get/get.dart';
import '../../domain/repositories/news_repository.dart';
import '../../data/models/news_article_model.dart';

class NewsController extends GetxController {
  final NewsRepository _newsRepository = Get.find();
  final RxList<NewsArticle> articles = <NewsArticle>[].obs;
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchArticles();
  }

  Future<void> fetchArticles() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final fetchedArticles = await _newsRepository.getTopHeadlines();
      articles.assignAll(fetchedArticles);
    } catch (e) {
      errorMessage.value = 'Failed to load news: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }
}