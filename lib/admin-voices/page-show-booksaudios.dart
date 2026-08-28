import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/Controller/audioController.dart';
import 'package:app_bocks/admin-voices/details-book-audio.dart';
import 'package:google_fonts/google_fonts.dart';

class AllBookAudiosPage extends StatelessWidget {
  final AudioController audioController = Get.find();
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // إعادة تعيين نتائج البحث عند العودة
        audioController.clearSearch();
        return true; // السماح بالعودة
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "الكتب الصوتية",
            style: GoogleFonts.cairo(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.deepOrangeAccent, // لون عصري لشريط العنوان
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: 'البحث عن كتب صوتية...',
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: Colors.grey[200], // خلفية لمدخل البحث
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (query) {
                  audioController.searchAudios(query);
                },
              ),
            ),
            Expanded(
              child: Obx(() {
                if (audioController.filteredAudios.isEmpty) {
                  return Center(
                    child: Text(
                      'لا توجد كتب صوتية متاحة',
                      style: GoogleFonts.cairo(fontSize: 18),
                    ),
                  );
                } else {
                  return GridView.builder(
                    padding: const EdgeInsets.all(10),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, // عدد الأعمدة في الشبكة
                      mainAxisSpacing: 15,
                      crossAxisSpacing: 15,
                      childAspectRatio: 0.75, // نسبة العرض إلى الارتفاع لجعل البطاقات أقصر
                    ),
                    itemCount: audioController.filteredAudios.length,
                    itemBuilder: (context, index) {
                      final audio = audioController.filteredAudios[index];
                      return InkWell(
                        onTap: () {
                          Get.to(BookAudioDetailsPage(audio: audio));
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15.0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 10,
                                offset: Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(15.0),
                                ),
                                child: Image.network(
                                  audio.coverUrl,
                                  height: 160, // تقليل ارتفاع الصورة لجعل الكارد أقصر
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Icon(Icons.broken_image, size: 100);
                                  },
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      audio.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.cairo(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    SizedBox(height: 5),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
              }),
            ),
          ],
        ),
      ),
    );
  }
}
