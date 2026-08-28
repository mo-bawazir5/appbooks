import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:image_picker/image_picker.dart';
import 'package:just_audio/just_audio.dart';
import 'package:rxdart/subjects.dart';

class PodcastController extends GetxController {
  RxList<PodcastModel> podcasts = RxList<PodcastModel>();
  final ImagePicker _picker = ImagePicker();
  Rx<File?> selectedImage = Rx<File?>(null);
    Rx<File?> selectedAudio = Rx<File?>(null);
    final AudioPlayer audioPlayer = AudioPlayer();
  RxBool isPlaying = false.obs;  // لمعرفة حالة التشغيل
   RxBool isPaused = false.obs;  // حالة الإيقاف المؤقت

Rx<Duration> positionStream = Duration.zero.obs;
  Rx<Duration> durationStream = Duration.zero.obs;
  Timer? _rewindTimer ;
   Timer? _forwardTimer ;
   RxList<PodcastModel> relatedPodcasts = RxList<PodcastModel>();

  
  
  @override
  void onInit() {
    super.onInit();
    fetchPodcasts();

    audioPlayer.positionStream.listen((position) {
      positionStream.value = position;
    });
     audioPlayer.durationStream.listen((duration) {
      durationStream.value = duration ?? Duration.zero;
    });
    // تأكد من أن الحالة تكون مضبوطة بشكل صحيح عند التهيئة
    isPlaying.value = false;
    isPaused.value = false;
  }

  @override
  void onClose() {
    audioPlayer.stop();  // تأكد من إيقاف التشغيل عند إغلاق الصفحة
    audioPlayer.dispose();
    super.onClose();
  }
  
  
  
  void startRewind() {
  // استمر في التراجع كل ثانية
  _rewindTimer = Timer.periodic(Duration(seconds: 1), (timer) {
    rewindPodcast(5); // يرجع 5 ثواني كل مرة
  });
}

void stopRewind() {
  // أوقف المؤقت
  _rewindTimer?.cancel();
}

void startForward() {
  // استمر في التقديم كل ثانية
  _forwardTimer = Timer.periodic(Duration(seconds: 1), (timer) {
    forwardPodcast(5); // يتقدم 5 ثواني كل مرة
  });
}

void stopForward() {
  // أوقف المؤقت
  _forwardTimer?.cancel();
}
  // دالة التقديم للخلف
  void rewindPodcast(int seconds) {
    final currentPosition = audioPlayer.position;
    final newPosition = currentPosition - Duration(seconds: seconds);
    audioPlayer.seek(newPosition < Duration.zero ? Duration.zero : newPosition);
  }
  // دالة التقديم للأمام
  void forwardPodcast(int seconds) {
    final currentPosition = audioPlayer.position;
    final maxDuration = audioPlayer.duration ?? Duration.zero;
    final newPosition = currentPosition + Duration(seconds: seconds);
    audioPlayer.seek(newPosition > maxDuration ? maxDuration : newPosition);
  }

  void playPodcast(String url) async {
  try {
    if (url.isEmpty) {
      print('Error: Audio URL is empty.');
      return;
    }

    // إيقاف أي بودكاست آخر قيد التشغيل
    if (isPlaying.value || isPaused.value) {
      await audioPlayer.stop();  // أوقف البودكاست الحالي قبل تشغيل الجديد
    }

    // قم بتشغيل البودكاست الجديد
    isPlaying.value = true;
    isPaused.value = false;

    await audioPlayer.setUrl(url);
    await audioPlayer.play();
  } catch (e) {
    print('Error playing podcast: $e');
    isPlaying.value = false;
    isPaused.value = false;
  }
}


  void pausePodcast() async {
    try {
      await audioPlayer.pause();
      isPlaying.value = false;
      isPaused.value = true;  // تحديث حالة الإيقاف المؤقت
    } catch (e) {
      print('Error pausing podcast: $e');
      isPlaying.value = true;
      isPaused.value = false;
    }
  }

  void resumePodcast() async {
    try {
      await audioPlayer.play();
      isPlaying.value = true;
      isPaused.value = false;  // لا نكون في حالة إيقاف مؤقت بعد الآن
    } catch (e) {
      print('Error resuming podcast: $e');
      
    }
  }

  void confirmDeletePodcast(PodcastModel podcast) async {
    bool? shouldDelete = await Get.dialog(
      AlertDialog(
        title: Text('تأكيد الحذف'),
        content: Text('هل أنت متأكد أنك تريد حذف هذا البودكاست؟'),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: true),
            child: Text('نعم'),
          ),
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text('لا'),
          ),
        ],
      ),
    );

    if (shouldDelete == true) {
      deletePodcast(podcast);
    }
  }

void deletePodcast(PodcastModel podcast) async {
    try {
      await FirebaseFirestore.instance.collection('podcasts').doc(podcast.id).delete();
      print('بودكاست تم حذفه بنجاح');
    } catch (e) {
      print('خطأ أثناء حذف البودكاست: $e');
    }
  }


  void fetchPodcasts() {
    FirebaseFirestore.instance.collection('podcasts').snapshots().listen((snapshot) {
      podcasts.value = snapshot.docs.map((doc) => PodcastModel.fromJson(doc.data() , doc.id)).toList();
    });
  }

  // دالة لاختيار الصورة
  Future<void> pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      selectedImage.value = File(pickedFile.path);
    } else {
      print('لم يتم اختيار أي صورة.');
    }
  }

  // دالة لتحميل الصورة إلى Firebase Storage
  Future<String?> uploadImage() async {
    if (selectedImage.value != null) {
      try {
        String fileName = DateTime.now().millisecondsSinceEpoch.toString();
        Reference storageReference = FirebaseStorage.instance.ref().child("podcast_images/$fileName");
        UploadTask uploadTask = storageReference.putFile(selectedImage.value!);
        TaskSnapshot storageSnapshot = await uploadTask;
        String downloadUrl = await storageSnapshot.ref.getDownloadURL();
        return downloadUrl;
      } catch (e) {
        print("حدث خطأ أثناء تحميل الصورة: $e");
        return null;
      }
    } else {
      print("لا توجد صورة لتحميلها.");
      return null;
    }
  }

   // دالة لاختيار الملف الصوتي
  Future<void> pickAudio() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.audio);
    if (result != null) {
      selectedAudio.value = File(result.files.single.path!);
    } else {
      print('لم يتم اختيار أي ملف صوتي.');
    }
  }

  // دالة لتحميل الملف الصوتي إلى Firebase Storage
  Future<String?> uploadAudio() async {
    if (selectedAudio.value != null) {
      try {
        String fileName = DateTime.now().millisecondsSinceEpoch.toString();
        Reference storageReference = FirebaseStorage.instance.ref().child("podcast_audios/$fileName");
        UploadTask uploadTask = storageReference.putFile(selectedAudio.value!);
        TaskSnapshot storageSnapshot = await uploadTask;
        String downloadUrl = await storageSnapshot.ref.getDownloadURL();
        return downloadUrl;
      } catch (e) {
        print("حدث خطأ أثناء تحميل الملف الصوتي: $e");
        return null;
      }
    } else {
      print("لا يوجد ملف صوتي لتحميله.");
      return null;
    }
}
 
   // دالة لجلب البودكاستات المرتبطة بإذاعة معينة
  Future<void> fetchPodcastsByRadio(String stationId) async {
  try {
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('podcasts')
        .where('stationId', isEqualTo: stationId)
        .get();
    relatedPodcasts.value = snapshot.docs
        .map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return PodcastModel.fromJson(data, doc.id);
        })
        .toList();
  } catch (e) {
    print('حدث خطأ أثناء جلب البودكاستات: $e');
  }
}


}



class PodcastModel {
  final String id;
  final String title;
  final String description;
  final String coverUrl;
  final String audioUrl;
  final String category;
    final String stationId; // إضافة معرف الإذاعة

  

  PodcastModel({
    required this.id,
    required this.title,
    required this.description,
    required this.coverUrl,
    required this.audioUrl,
    required this.category,
        required this.stationId,

  });

  factory PodcastModel.fromJson(Map<String, dynamic> json ,String id) {
    return PodcastModel(
      id: id,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      coverUrl: json['coverUrl'] ?? '',
      audioUrl: json['audioUrl'] ?? '',
      category: json['category'] ?? '',
            stationId: json['stationId'] ?? '', // قراءة معرف الإذاعة

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'coverUrl': coverUrl,
      'audioUrl': audioUrl,
      'category': category,
            'stationId': stationId, // حفظ معرف الإذاعة

    };
  }
}
