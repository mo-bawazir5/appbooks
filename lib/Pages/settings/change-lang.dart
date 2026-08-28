import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocalizationService extends Translations {
  static final langs = [
    'English',
    'العربية',
  ];

  static final locales = [
    Locale('en', 'US'),
    Locale('ar', 'SA'),
  ];

  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': {
          'hello': 'Hello',
          'settings': 'Settings',
          'change_language': 'Change Language',
          // Add more translations here
        },
        'ar_SA': {
          'hello': 'مرحبا',
          'settings': 'الإعدادات',
          'change_language': 'تغيير اللغة',
          // Add more translations here
        }
      };

  void changeLocale(String lang) {
    final locale = getLocaleFromLanguage(lang);
    Get.updateLocale(locale!);
  }

  Locale? getLocaleFromLanguage(String lang) {
    for (int i = 0; i < langs.length; i++) {
      if (lang == langs[i]) return locales[i];
    }
    return Get.locale;
  }
}
