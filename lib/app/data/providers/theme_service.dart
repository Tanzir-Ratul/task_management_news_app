import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class ThemeService {
  final _box = GetStorage();
  final String _key = 'isDarkMode';

  /// Get the current theme mode from local storage.
  ThemeMode get themeMode => _loadThemeFromBox() ? ThemeMode.dark : ThemeMode.light;

  /// Check if dark mode is enabled in local storage.
  bool _loadThemeFromBox() {
    final bool? isDarkMode = _box.read(_key);
    return isDarkMode ?? false;
  }

  /// Save the theme mode to local storage.
  _saveThemeToBox(bool isDarkMode) => _box.write(_key, isDarkMode);

  /// Toggle the theme mode and save the preference.
  void switchTheme() {
    _saveThemeToBox(!_loadThemeFromBox());
  }
}
