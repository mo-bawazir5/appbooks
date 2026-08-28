import 'package:app_bocks/Controller/audioController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/Controller/BookController.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';

class adad extends StatelessWidget {
  final AudioController audioController = Get.put(AudioController());
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  File? imageFile;
  File? audioFile;

  Future<void> _pickImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.image);
    if (result != null) {
      imageFile = File(result.files.single.path!);
    }
  }

  Future<void> _pickAudio() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp3', 'wav'],
    );
    if (result != null) {
      audioFile = File(result.files.single.path!);
    }
  }

  Future<void> _uploadBookAudio() async {
    if (imageFile != null && audioFile != null) {
      await audioController.uploadBookAudio(
        imageFile!,
        titleController.text,
        descriptionController.text,
        audioFile!,
      );
      Get.back(); // Go back to the previous screen after uploading
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Book Audio'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(labelText: 'Description'),
            ),
            ElevatedButton(
              onPressed: _pickImage,
              child: Text('Upload Image'),
            ),
            ElevatedButton(
              onPressed: _pickAudio,
              child: Text('Upload Audio'),
            ),
            ElevatedButton(
              onPressed: _uploadBookAudio,
              child: Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
