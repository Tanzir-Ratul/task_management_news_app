import 'package:get/get.dart';
import '../../domain/repositories/news_repository.dart';
import '../controllers/news_controller.dart';

class NewsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NewsRepository());
    Get.lazyPut(() => NewsController());
  }
}