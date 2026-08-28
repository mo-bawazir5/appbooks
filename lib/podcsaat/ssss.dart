import 'package:app_bocks/podcsaat/controller-podcsat.dart';
import 'package:app_bocks/podcsaat/detalils-podcsat.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class PodcastsByRadioPage extends StatelessWidget {
  final String stationId;
  PodcastsByRadioPage({required this.stationId});

  @override
  Widget build(BuildContext context) {
    final PodcastController podcastController = Get.find();

    return Scaffold(
      appBar: AppBar(
        title: Text('البودكاستات المرتبطة بالإذاعة'),
      ),
      body: Obx(() {
        if (podcastController.relatedPodcasts.isEmpty) {
          return Center(child: Text('لا توجد بودكاستات مرتبطة بهذا الراديو.'));
        } else {
          return Padding(
            padding: const EdgeInsets.all(8.0), // إضافة حواف للمحتوى
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // عدد الأعمدة في الشبكة
                crossAxisSpacing: 10.0, // المسافة الأفقية بين العناصر
                mainAxisSpacing: 10.0, // المسافة الرأسية بين العناصر
                childAspectRatio: 3 / 4, // نسبة العرض إلى الارتفاع
              ),
              itemCount: podcastController.relatedPodcasts.length,
              itemBuilder: (context, index) {
                final podcast = podcastController.relatedPodcasts[index];
                return GestureDetector(
                  onTap: () {
                    Get.to(PodcastDetailsPage(podcast: podcast)); // التنقل إلى صفحة التفاصيل
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0), // جعل الحواف دائرية
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10.0), // قص الزوايا لتناسب تصميم البطاقة
                      child: GridTile(
                        child: podcast.coverUrl != ''
                            ? Image.network(
                                podcast.coverUrl,
                                fit: BoxFit.cover, // جعل الصورة تغطي المساحة بالكامل
                                errorBuilder: (context, error, stackTrace) {
                                  return Icon(Icons.broken_image, size: 50); // التعامل مع حالة الخطأ
                                },
                              )
                            : Icon(Icons.broken_image, size: 50), // في حال لم تكن الصورة موجودة
                        footer: Container(
                          color: Colors.black54, // خلفية شفافة للنص
                          padding: const EdgeInsets.all(8.0),
                          alignment: Alignment.center,
                          child: Text(
                            podcast.title,
                            style: TextStyle(
                              color: Colors.white, // النص باللون الأبيض ليتناسب مع الخلفية
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1, // السماح بسطر واحد فقط للنص
                            overflow: TextOverflow.ellipsis, // قص النص إذا كان طويلاً
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        }
      }),
    );
  }
}
