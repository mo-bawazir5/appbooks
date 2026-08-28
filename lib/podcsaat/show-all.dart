import 'package:app_bocks/podcsaat/controller-podcsat.dart';
import 'package:app_bocks/podcsaat/detalils-podcsat.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class AllPodcastsPage extends StatelessWidget {
  final PodcastController podcastController = Get.put(PodcastController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'جميع البودكسات',
          style: GoogleFonts.cairo(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.black,
        elevation: 2, // تأثير خفيف لشريط العنوان
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Obx(() {
        if (podcastController.podcasts.isEmpty) {
          return Center(
            child: Text(
              'لا يوجد بودكاستات متاحة.',
              style: GoogleFonts.cairo(fontSize: 18, color: Colors.grey),
            ),
          );
        } else {
          return SingleChildScrollView( // إضافة ScrollView للسماح بالتمرير
            child: GridView.builder(
              physics: NeverScrollableScrollPhysics(), // إيقاف التمرير في GridView
              shrinkWrap: true, // يسمح باستخدام المساحة المتاحة
              padding: EdgeInsets.all(10),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // عدد الأعمدة
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.6, // ضبط نسبة الطول إلى العرض للكارد
              ),
              itemCount: podcastController.podcasts.length,
              itemBuilder: (context, index) {
                var podcast = podcastController.podcasts[index];
                return GestureDetector(
                  onTap: () {
                    Get.to(() => PodcastDetailsPage(podcast: podcast));
                  },
                  child: Hero(
                    tag: podcast.id, // استخدام الـ Hero لانتقال سلس
                    child: Card(
                      elevation: 5, // ارتفاع الظل
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15), // زوايا ناعمة
                      ),
                      shadowColor: Colors.black26, // لون الظل الخفيف
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // صورة أكبر مع زوايا دائرية
                            Container(
                              height: 180, // زيادة ارتفاع الصورة
                              width: 180, // زيادة عرض الصورة
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(90), // لجعل الصورة دائرية
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 10,
                                    offset: Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(30), // قص الصورة بشكل دائري
                                child: Image.network(
                                  podcast.coverUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Icon(Icons.broken_image, size: 80);
                                  },
                                ),
                              ),
                            ),
                            SizedBox(height: 12),
                            // عنوان البودكاست
                            Text(
                              podcast.title,
                              style: GoogleFonts.cairo(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 8),
                            // الوصف المختصر للبودكاست
                            Text(
                              podcast.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.cairo(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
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
