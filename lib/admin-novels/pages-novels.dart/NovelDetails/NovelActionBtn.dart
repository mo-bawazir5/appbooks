import 'package:app_bocks/Pages/BookPage/BookPage.dart';
import 'package:app_bocks/admin-novels/pages-novels.dart/NovelPage.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NovelActionBtn extends StatelessWidget {
  final String bookUrl;
  const NovelActionBtn({super.key, required this.bookUrl});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.to(NovelPage(
          bookUrl: bookUrl,
        ));
      },
      child: Container(
        height: 43, // ارتفاع الزر
        width: 120, // عرض الزر
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            colors: [
              Color(0xFFFF911A),
              Color(0xFFff721e),
              Color(0xFFff721e),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ), // التدرج اللوني
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3), // تأثير الظل
            ),
          ],
        ),
        child: Center(
          child: Icon(
            EvaIcons.book,
            color: Colors.white,
            size: 30, // حجم الأيقونة
          ),
        ),
      ),
    );
  }
}
