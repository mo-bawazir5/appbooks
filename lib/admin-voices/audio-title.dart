import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/Models/audioModel.dart';
import 'package:app_bocks/Controller/audioController.dart';
import 'package:app_bocks/admin-voices/details-book-audio.dart';

class AudioTile extends StatelessWidget {
  final BookAudioModel audio;

  const AudioTile({required this.audio, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.to(() => BookAudioDetailsPage(audio: audio));
      },
      child: Column(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                audio.coverUrl,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.broken_image, size: 100);
                },
              ),
            ),
          ),
          SizedBox(height: 5),
          Text(
            audio.title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
