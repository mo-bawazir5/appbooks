import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/root/internacionalization.dart';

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
        },
        'ar_SA': {
          'hello': 'مرحبا',
          'settings': 'الإعدادات',
          'change_language': 'تغيير اللغة',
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
