import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/app_strings.dart';
import '../core/theme/app_theme.dart';


class SettingsController extends GetxController {
  final RxBool isDarkMode = false.obs;
  final RxString currentLanguage = 'en_US'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSavedSettings();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> _loadSavedSettings() async {
    final prefs = await SharedPreferences.getInstance();

    final savedDarkMode = prefs.getBool(AppConstants.themeKey) ?? false;
    isDarkMode.value = savedDarkMode;


    final savedLanguage = prefs.getString(AppConstants.languageKey) ?? 'en_US';
    currentLanguage.value = savedLanguage;


    _applyTheme(savedDarkMode);
    _applyLanguage(savedLanguage);
  }


  Future<void> toggleTheme() async {
    final newValue = !isDarkMode.value;
    isDarkMode.value = newValue;


    _applyTheme(newValue);


    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.themeKey, newValue);

  }

  void _applyTheme(bool dark) {
    Get.changeTheme(dark ? AppTheme.darkTheme : AppTheme.lightTheme);
  }


  Future<void> changeLanguage(String langCode) async {
    currentLanguage.value = langCode;


    _applyLanguage(langCode);


    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.languageKey, langCode);

  }

  void _applyLanguage(String langCode) {
    final locale = langCode == 'ar_AR'
        ? const Locale('ar', 'AR')
        : const Locale('en', 'US');


    Get.updateLocale(locale);
  }


  bool get isArabic => currentLanguage.value == 'ar_AR';


  String get languageName => isArabic ? 'العربية' : 'English';
}
