import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AdminRadioController extends GetxController {
  final TextEditingController radioNameController = TextEditingController();
  Rx<File?> selectedImage = Rx<File?>(null);
  final ImagePicker _picker = ImagePicker();
  RxString _currentImageUrl = ''.obs; // استخدام RxString لسهولة التحديث
   String get currentImageUrl => _currentImageUrl.value;
     RxList<Map<String, dynamic>> radios = <Map<String, dynamic>>[].obs; // قائمة لتخزين الإذاعات

  @override
void onInit() {
  super.onInit();
  fetchAllRadios(); // جلب البيانات فور تحميل الصفحة
}

  Future<void> pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      selectedImage.value = File(pickedFile.path);
    }
  }

  Future<String?> uploadImage() async {
    if (selectedImage.value != null) {
      try {
        String fileName = DateTime.now().millisecondsSinceEpoch.toString();
        Reference storageReference = FirebaseStorage.instance.ref().child("radio_images/$fileName");
        UploadTask uploadTask = storageReference.putFile(selectedImage.value!);
        TaskSnapshot storageSnapshot = await uploadTask;
        return await storageSnapshot.ref.getDownloadURL();
      } catch (e) {
        print("حدث خطأ أثناء تحميل الصورة: $e");
        return null;
      }
    } else {
      print("لا توجد صورة لتحميلها.");
      return null;
    }
  }

  Future<void> addRadio() async {
    String? imageUrl = await uploadImage();
    if (imageUrl != null) {
      try {
        await FirebaseFirestore.instance.collection('radios').add({
          'name': radioNameController.text,
          'imageUrl': imageUrl,
        });
        Get.back(); // العودة إلى الصفحة السابقة
        print("تم إضافة الإذاعة بنجاح");
      } catch (error) {
        print("حدث خطأ أثناء إضافة الإذاعة: $error");
      }
    } else {
      print("حدث خطأ أثناء تحميل صورة الإذاعة.");
    }
  }

  Future<void> confirmAndDeleteRadio(String documentId) async {
    bool? shouldDelete = await Get.dialog(
      AlertDialog(
        title: Text('تأكيد الحذف'),
        content: Text('هل أنت متأكد أنك تريد حذف هذه الإذاعة؟'),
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
      await deleteRadio(documentId);
    }
  }

  Future<void> deleteRadio(String documentId) async {
    try {
      await FirebaseFirestore.instance.collection('radios').doc(documentId).delete();
      print("تم حذف الإذاعة بنجاح");
    } catch (e) {
      print("حدث خطأ أثناء حذف الإذاعة: $e");
    }
  }

  Future<void> fetchRadioData(String documentId) async {
  try {
    DocumentSnapshot doc = await FirebaseFirestore.instance.collection('radios').doc(documentId).get();
    if (doc.exists) {
      radioNameController.text = doc['name'];
      _currentImageUrl.value = doc['imageUrl']; // حفظ URL الصورة الحالية
      selectedImage.value = null; // قم بإيقاف استخدام File هنا
    }
  } catch (e) {
    print("حدث خطأ أثناء جلب بيانات الإذاعة: $e");
  }
}


  Future<void> updateRadio(String documentId) async {
    String? imageUrl = await uploadImage();
    imageUrl ??= _currentImageUrl.value; // استخدم الصورة الحالية إذا لم يتم تحميل صورة جديدة
    try {
      await FirebaseFirestore.instance.collection('radios').doc(documentId).update({
        'name': radioNameController.text,
        'imageUrl': imageUrl,
      });
      Get.back(); // العودة إلى الصفحة السابقة
      print("تم تعديل الإذاعة بنجاح");
    } catch (error) {
      print("حدث خطأ أثناء تعديل الإذاعة: $error");
    }
  }

  // جلب جميع الإذاعات
  Future<void> fetchAllRadios() async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance.collection('radios').get();
      radios.value = querySnapshot.docs.map((doc) => {
        'id': doc.id,
        'name': doc['name'],
        'imageUrl': doc['imageUrl'],
      }).toList();
    } catch (e) {
      print("حدث خطأ أثناء جلب جميع الإذاعات: $e");
    }
  }

}
