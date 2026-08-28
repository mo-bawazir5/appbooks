import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/podcsaat/controller-radios.dart';

class AdminEditRadioPage extends StatefulWidget {
  final String documentId;

  AdminEditRadioPage({required this.documentId});

  @override
  _AdminEditRadioPageState createState() => _AdminEditRadioPageState();
}

class _AdminEditRadioPageState extends State<AdminEditRadioPage> {
  final AdminRadioController _controller = Get.find<AdminRadioController>();

  @override
  void initState() {
    super.initState();
    _fetchRadioData();
  }

  Future<void> _fetchRadioData() async {
    await _controller.fetchRadioData(widget.documentId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تعديل الإذاعة')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              controller: _controller.radioNameController,
              decoration: InputDecoration(labelText: 'اسم الإذاعة'),
            ),
            SizedBox(height: 16),
            Obx(() {
              return _controller.selectedImage.value != null
                  ? Image.file(
                      _controller.selectedImage.value!,
                      height: 100,
                      width: 100,
                      fit: BoxFit.cover,
                    )
                  : _controller.currentImageUrl.isNotEmpty
                      ? Image.network(
                          _controller.currentImageUrl,
                          height: 100,
                          width: 100,
                          fit: BoxFit.cover,
                        )
                      : Text('لا توجد صورة محددة');
            }),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _controller.pickImage,
              child: Text('اختيار صورة'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                String? imageUrl = await _controller.uploadImage();
                if (imageUrl == null) {
                  imageUrl = _controller.currentImageUrl; // استخدم الصورة الحالية إذا لم يتم تحميل صورة جديدة
                }
                try {
                  await FirebaseFirestore.instance.collection('radios').doc(widget.documentId).update({
                    'name': _controller.radioNameController.text,
                    'imageUrl': imageUrl,
                  });
                  Get.back(); // العودة إلى الصفحة السابقة
                  print("تم تعديل الإذاعة بنجاح");
                } catch (error) {
                  print("حدث خطأ أثناء تعديل الإذاعة: $error");
                }
              },
              child: Text('حفظ التعديلات'),
            ),
          ],
        ),
      ),
    );
  }
}
