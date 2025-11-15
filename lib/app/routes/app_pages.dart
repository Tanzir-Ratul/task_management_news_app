
import 'package:get/get.dart';
import 'package:task_management_news_app/app/presentation/bindings/root_binding.dart';
import 'package:task_management_news_app/app/presentation/pages/root_page.dart';
import 'package:task_management_news_app/app/presentation/bindings/news_binding.dart';
import 'package:task_management_news_app/app/presentation/pages/news_page.dart';
import 'package:task_management_news_app/app/presentation/pages/news_detail_page.dart';
import 'package:task_management_news_app/app/presentation/bindings/profile_binding.dart';
import 'package:task_management_news_app/app/presentation/pages/profile_page.dart';

import '../presentation/bindings/home_binding.dart';
import '../presentation/pages/home_page.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.root,
      page: () => const RootPage(),
      binding: RootBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.news,
      page: () => const NewsPage(),
      binding: NewsBinding(),
    ),
    GetPage(
      name: AppRoutes.newsDetail,
      page: () => NewsDetailPage(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfilePage(),
      binding: ProfileBinding(),
    ),
  ];
}