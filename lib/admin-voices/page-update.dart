import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/Controller/audioController.dart';
import 'package:app_bocks/Models/audioModel.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';

class upup extends StatefulWidget {
  final BookAudioModel audio;

  upup({required this.audio});

  @override
  _upupState createState() => _upupState();
}

class _upupState extends State<upup> {
  final AudioController audioController = Get.find<AudioController>();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  File? imageFile;
  File? audioFile;

  @override
  void initState() {
    super.initState();
    titleController.text = widget.audio.title;
    descriptionController.text = widget.audio.description;
  }

  Future<void> _pickImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.image);
    if (result != null) {
      setState(() {
        imageFile = File(result.files.single.path!);
      });
    }
  }

  Future<void> _pickAudio() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp3', 'wav'],
    );
    if (result != null) {
      setState(() {
        audioFile = File(result.files.single.path!);
      });
    }
  }

  Future<void> _updateBookAudio() async {
    await audioController.updateBookAudio(
      widget.audio.id,
      titleController.text,
      descriptionController.text,
      imageFile,
      audioFile,
    );
    Get.back(); // Go back to the previous screen after updating
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Update Book Audio'),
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
              onPressed: _updateBookAudio,
              child: Text('Update'),
            ),
          ],
        ),
      ),
    );
  }
}
