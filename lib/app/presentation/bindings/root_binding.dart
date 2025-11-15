import 'package:get/get.dart';

import '../../data/providers/notification_service.dart';
import '../../domain/repositories/news_repository.dart';
import '../../domain/repositories/task_repository.dart';
import '../controllers/home_controller.dart';
import '../controllers/news_controller.dart';
import '../controllers/profile_controller.dart';
import '../controllers/theme_controller.dart';
import '../pages/root_page.dart';

class RootBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RootController());
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => TaskRepository());
    Get.lazyPut(() => NotificationService());
    Get.lazyPut(() => NewsController());
    Get.lazyPut(() => NewsRepository());
    Get.lazyPut(() => ProfileController());
    Get.lazyPut(() => ThemeController());
  }
}
