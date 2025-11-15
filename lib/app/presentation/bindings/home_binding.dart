import 'package:get/get.dart';

import '../../data/providers/notification_service.dart';
import '../../domain/repositories/task_repository.dart';
import '../controllers/home_controller.dart';


class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NotificationService());
    Get.lazyPut(() => TaskRepository());
    Get.lazyPut(() => HomeController());
  }
}