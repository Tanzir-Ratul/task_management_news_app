import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/providers/theme_service.dart';

class ThemeController extends GetxController {
  final ThemeService _themeService = ThemeService();
  late RxBool _isDarkMode;

  @override
  void onInit() {
    super.onInit();
    _isDarkMode = (_themeService.themeMode == ThemeMode.dark).obs;
  }

  /// Get the current theme mode.
  ThemeMode get themeMode => _isDarkMode.value ? ThemeMode.dark : ThemeMode.light;

  /// Check if dark mode is currently enabled.
  bool get isDarkMode => _isDarkMode.value;

  /// Toggle the theme mode and update the application theme.
  void toggleTheme() {
    _themeService.switchTheme();
    _isDarkMode.value = !_isDarkMode.value; // Update the observable
    Get.changeThemeMode(themeMode);
  }
}
