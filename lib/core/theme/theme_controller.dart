import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  // Reactive theme mode
  final _isDarkMode = false.obs;

  // Getter for ThemeMode
  ThemeMode get theme => _isDarkMode.value ? ThemeMode.dark : ThemeMode.light;

  // Toggle theme
  void toggleTheme() {
    _isDarkMode.value = !_isDarkMode.value;
    Get.changeThemeMode(theme);
  }

  // Set dark/light explicitly
  void setDarkMode(bool isDark) {
    _isDarkMode.value = isDark;
    Get.changeThemeMode(theme);
  }

  // Optional: persist theme in storage
  // final _storage = GetStorage();
  // void loadTheme() => _isDarkMode.value = _storage.read('isDark') ?? false;
  // void saveTheme() => _storage.write('isDark', _isDarkMode.value);
}
