import 'package:app_bocks/podcsaat/controller-podcsat.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminAddPodcastPage extends StatelessWidget {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController audioUrlController = TextEditingController();
  final TextEditingController stationNameController = TextEditingController();
  final PodcastController podcastController = Get.put(PodcastController());
  final List<String> categories = ["قصصي", "رومنسي", "برمجي"];
  String selectedCategory = "قصصي";
  String? stationImageUrl;
  String? selectedStationId; // حقل اختيار الإذاعة

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('إضافة بودكاست')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              controller: titleController,
              decoration: InputDecoration(labelText: 'اسم البودكاست'),
            ),
            TextFormField(
              controller: descriptionController,
              decoration: InputDecoration(labelText: 'وصف البودكاست'),
            ),
            DropdownButtonFormField<String>(
              value: selectedCategory,
              items: categories.map((String category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (String? newValue) {
                selectedCategory = newValue!;
              },
              decoration: InputDecoration(labelText: 'نوع البودكاست'),
            ),
            FutureBuilder<List<Map<String, dynamic>>>(
              future: _fetchRadios(), // دالة لجلب الإذاعات
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return CircularProgressIndicator();
                } else if (snapshot.hasError) {
                  return Text('حدث خطأ');
                } else {
                  return DropdownButtonFormField<String>(
                    value: selectedStationId,
                    items: snapshot.data!.map((radio) {
                      return DropdownMenuItem<String>(
                        value: radio['id'],
                        child: Text(radio['name']),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      selectedStationId = newValue!;
                    },
                    decoration: InputDecoration(labelText: 'اختيار الإذاعة'),
                  );
                }
              },
            ),
            ElevatedButton(
              onPressed: () async {
                await podcastController.pickImage();
                stationImageUrl = await podcastController.uploadImage();
              },
              child: Text('إضافة صورة البودكاست'),
            ),
            ElevatedButton(
              onPressed: () async {
                await podcastController.pickAudio();
              },
              child: Text('إضافة ملف صوتي'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                String? coverUrl = await podcastController.uploadImage();
                String? audioUrl = await podcastController.uploadAudio();

                if (coverUrl != null && audioUrl != null && stationImageUrl != null && selectedStationId != null) {
                  FirebaseFirestore.instance.collection('podcasts').add({
                    'title': titleController.text,
                    'description': descriptionController.text,
                    'coverUrl': coverUrl,
                    'audioUrl': audioUrl,
                    'category': selectedCategory,
                    'stationId': selectedStationId, // حفظ معرف الإذاعة
                  });
                  Get.back();
                } else {
                  print("Error uploading cover image, audio file, or station image");
                }
              },
              child: Text('حفظ البودكاست'),
            ),
          ],
        ),
      ),
    );
  }

  Future<List<Map<String, dynamic>>> _fetchRadios() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance.collection('radios').get();
    return querySnapshot.docs.map((doc) => {
      'id': doc.id,
      'name': doc['name'],
    }).toList();
  }
}
