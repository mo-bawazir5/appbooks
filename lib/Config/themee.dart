import 'package:flutter/material.dart';

class CustomPageTheme {
  static ThemeData get theme {
    return ThemeData(
      primaryColor: Colors.green, // اللون الأساسي للصفحة
      scaffoldBackgroundColor: Colors.white, // لون الخلفية
      fontFamily: 'Arial', // نوع الخط

      // إعداد النصوص
      textTheme: TextTheme(
        displayLarge: TextStyle(
            fontSize: 32.0, fontWeight: FontWeight.bold, color: Colors.black),
        titleLarge: TextStyle(
            fontSize: 24.0, fontWeight: FontWeight.bold, color: Colors.black),
        bodyMedium:
            TextStyle(fontSize: 16.0, color: Colors.black87), // النص العادي
      ),

      // إعداد الأزرار
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          textStyle: TextStyle(fontSize: 16), // نوع الخط وحجم النص في الأزرار
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30), // حواف دائرية
          ),
        ),
      ),
    );
  }
}
