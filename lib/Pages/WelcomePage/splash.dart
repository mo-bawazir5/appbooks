// صفحة الشعار Splash Screen
import 'dart:async';

import 'package:app_bocks/Pages/WelcomePage/WelcomePage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // تعيين مؤقت لمدة 3 ثواني قبل الانتقال إلى صفحة الترحيب
    Timer(Duration(seconds: 3), () {
      Get.off(WelcomePage()); // الانتقال إلى صفحة الترحيب بعد انتهاء المؤقت
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // خلفية داكنة
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/img/ddd.png', // الشعار الذي سيتم عرضه
              width: 150,
              height: 150,
            ),
            SizedBox(height: 20),
            Text(
              "E - Book Store",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            CircularProgressIndicator( // مؤشر الانتظار
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}