import 'package:app_bocks/podcsaat/controller-podcsat.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditPodcastPage extends StatelessWidget {
  final PodcastModel podcast;
  final PodcastController podcastController = Get.put(PodcastController());

  EditPodcastPage({required this.podcast});

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // ملء النصوص الحالية بقيم البودكاست
    titleController.text = podcast.title;
    descriptionController.text = podcast.description;

    return Scaffold(
      appBar: AppBar(title: Text('تعديل البودكاست')),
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
            ElevatedButton(
              onPressed: () async {
                await podcastController.pickImage();
              },
              child: Text('تغيير صورة الغلاف'),
            ),
            ElevatedButton(
              onPressed: () async {
                await podcastController.pickAudio();
              },
              child: Text('تغيير الملف الصوتي'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                String? coverUrl = await podcastController.uploadImage();
                String? audioUrl = await podcastController.uploadAudio();

                if (coverUrl == null) coverUrl = podcast.coverUrl;
                if (audioUrl == null) audioUrl = podcast.audioUrl;

                FirebaseFirestore.instance.collection('podcasts').doc(podcast.id).update({
                  'title': titleController.text,
                  'description': descriptionController.text,
                  'coverUrl': coverUrl,
                  'audioUrl': audioUrl,
                });
                Get.back(); // العودة بعد الحفظ
              },
              child: Text('حفظ التعديلات'),
            ),
          ],
        ),
      ),
    );
  }
}
