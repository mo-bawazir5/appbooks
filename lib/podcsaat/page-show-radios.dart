import 'package:app_bocks/podcsaat/controller-podcsat.dart';
import 'package:app_bocks/podcsaat/ssss.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/podcsaat/controller-radios.dart';

class RadioGridPage extends StatelessWidget {
  final AdminRadioController _controller = Get.find<AdminRadioController>();
  final PodcastController podcastController = Get.put(PodcastController());

  @override
  Widget build(BuildContext context) {
    // جلب البيانات عند تحميل الصفحة
    _controller.fetchAllRadios();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'الإذاعات',
          style: TextStyle(color: Colors.white), // تخصيص نص العنوان
        ),
        backgroundColor: Colors.black, // خلفية داكنة لشريط العنوان
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Obx(() {
        if (_controller.radios.isEmpty) {
          return Center(child: CircularProgressIndicator());
        }

        return Padding(
          padding: const EdgeInsets.all(8.0), // إضافة حواف للمحتوى
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // عدد الأعمدة في الشبكة
              crossAxisSpacing: 10.0, // المسافة الأفقية بين العناصر
              mainAxisSpacing: 10.0, // المسافة الرأسية بين العناصر
              childAspectRatio: 1, // جعل الشكل دائريًا (نسبة العرض إلى الارتفاع 1)
            ),
            itemCount: _controller.radios.length,
            itemBuilder: (context, index) {
              final radio = _controller.radios[index];
              return GestureDetector(
                onTap: () async {
                  await podcastController.fetchPodcastsByRadio(radio['id']);
                  Get.to(PodcastsByRadioPage(stationId: radio['id']));
                },
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0), // جعل الحواف دائرية
                  ),
                  elevation: 5, // ارتفاع الظل
                  shadowColor: Colors.black26, // لون الظل
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20.0), // قص الزوايا لتتناسب مع تصميم البطاقة
                    child: Stack(
                      children: [
                        // صورة الخلفية
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20.0),
                            image: DecorationImage(
                              image: NetworkImage(radio['imageUrl']),
                              fit: BoxFit.cover, // جعل الصورة تغطي المساحة بالكامل
                            ),
                          ),
                          width: double.infinity, // عرض الصورة بالكامل
                          height: double.infinity, // ارتفاع الصورة بالكامل
                        ),
                        // إضافة طبقة شفافة على الصورة
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.black54, // إضافة خلفية شفافة للنص
                            borderRadius: BorderRadius.circular(20.0), // قص الزوايا لتتناسب مع تصميم البطاقة
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            radio['name'],
                            style: TextStyle(
                              color: Colors.white, // النص باللون الأبيض ليتناسب مع الخلفية
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1, // السماح بسطر واحد فقط للنص
                            overflow: TextOverflow.ellipsis, // قص النص إذا كان طويلاً
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
