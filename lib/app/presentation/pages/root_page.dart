import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_news_app/app/presentation/pages/home_page.dart';
import 'package:task_management_news_app/app/presentation/pages/profile_page.dart';

import 'news_page.dart';


class RootController extends GetxController {
  final PageController pageController = PageController();
  final RxInt _selectedIndex = 0.obs;

  int get selectedIndex => _selectedIndex.value;

  void setSelectedIndex(int index) {
    _selectedIndex.value = index;
    pageController.animateToPage(index, duration: const Duration(milliseconds: 300), curve: Curves.ease);
  }
}

class RootPage extends GetView<RootController> {
  const RootPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: controller.pageController,
        children: const <Widget>[
          HomePage(),
          NewsPage(),
          ProfilePage(),
        ],
      ),
      bottomNavigationBar: Obx(() => BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.task),
            label: 'Tasks',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.newspaper),
            label: 'News',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: controller.selectedIndex,
        onTap: controller.setSelectedIndex,
      )),
    );
  }
}
