import 'package:app_bocks/Controller/BookController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/Models/audioModel.dart';
import 'package:app_bocks/Controller/audioController.dart';
import 'package:app_bocks/Components/BackButton.dart';

class BookAudioDetailsPage extends StatelessWidget {
  final BookAudioModel audio;

  BookAudioDetailsPage({required this.audio});

  @override
  Widget build(BuildContext context) {
    final AudioController audioController = Get.find<AudioController>();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section
            Stack(
              children: [
                Container(
                  height: 550,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(audio.coverUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.6),
                          Colors.black.withOpacity(0.2),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ),

                
                Positioned(
                  top: 50,
                  left: 20,
                  right: 20,
                  child: BookAudioDetailsHeader(
                    coverUrl: audio.coverUrl,
                    title: audio.title,
                    description: audio.description,
                    audio: audio,
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Column(
                      children: [
                        Icon(Icons.headset, size: 48, color: Colors.white),
                        const SizedBox(height: 10),
                        Text(
                          "كتاب صوتي",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Audio Description Section
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "About the Audio",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    audio.description,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 30),
                 Padding(
                   padding: const EdgeInsets.only(left: 30),
                   child: Row(
                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                     children: [
                       // Play/Pause Button
                       Obx(() {
                         final isPlaying = audioController.isPlayingMap[audio.id]?.value ?? false;
                         return InkWell(
                           onTap: () {
                             audioController.playPauseStopAudio(audio, isPlaying ? 'stop' : 'play');
                           },
                           child: AnimatedContainer(
                             duration: Duration(milliseconds: 200),
                             height: 60,
                             width: 160,
                             decoration: BoxDecoration(
                               borderRadius: BorderRadius.circular(20),
                               gradient: LinearGradient(
                                 colors: isPlaying
                    ? [Color(0xFF4CAF50), Color(0xFF8BC34A)] // لون أخضر عند التشغيل
                    : [Color(0xFF2196F3), Color(0xFF64B5F6)], // لون أزرق عند التوقف
                                 begin: Alignment.topLeft,
                                 end: Alignment.bottomRight,
                               ),
                               boxShadow: [
                                 BoxShadow(
                                   color: Colors.black.withOpacity(0.2),
                                   spreadRadius: 2,
                                   blurRadius: 5,
                                   offset: Offset(0, 3),
                                 ),
                               ],
                             ),
                             child: Center(
                               child: Row(
                                 mainAxisAlignment: MainAxisAlignment.center,
                                 children: [
                                   Icon(
                    isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
                    color: Colors.white,
                    size: 28,
                                   ),
                                   const SizedBox(width: 8),
                                   Text(
                    isPlaying ? 'Pause' : 'Play',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                                   ),
                                 ],
                               ),
                             ),
                           ),
                         );
                       }),
                       // Stop Button
                       Obx(() {
                         final isPlaying = audioController.isPlayingMap[audio.id]?.value ?? false;
                         return Visibility(
                           visible: isPlaying,
                           child: InkWell(
                             onTap: () {
                               audioController.playPauseStopAudio(audio, 'stop');
                             },
                             child: AnimatedContainer(
                               duration: Duration(milliseconds: 200),
                               height: 60,
                               width: 160,
                               decoration: BoxDecoration(
                                 borderRadius: BorderRadius.circular(30),
                                 color: Colors.redAccent,
                                 boxShadow: [
                                   BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(0, 3),
                                   ),
                                 ],
                               ),
                               child: Center(
                                 child: Row(
                                   mainAxisAlignment: MainAxisAlignment.center,
                                   children: [
                    Icon(Icons.stop_circle, color: Colors.white, size: 28),
                    const SizedBox(width: 8),
                    Text(
                      'Stop',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                                   ],
                                 ),
                               ),
                             ),
                           ),
                         );
                       }),
                     ],
                   ),
                 )

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BookAudioDetailsHeader extends StatelessWidget {
  final String coverUrl;
  final String title;
  final String description;
  final BookAudioModel audio;

  const BookAudioDetailsHeader({
    Key? key,
    required this.coverUrl,
    required this.title,
    required this.description,
    required this.audio,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final BookController bookController = Get.find<BookController>();
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
      icon: Icon(Icons.arrow_back, color: Colors.white),
      onPressed: () {
        Navigator.of(context).pop(); // الرجوع إلى الصفحة السابقة
      },
    ),
          //  MyBackButton(),
            Obx(() {
              bool isFavorite = bookController.favoriteAudios
                  .any((favoriteAudio) => favoriteAudio.id == audio.id);
              return IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : Colors.grey,
                  size: 28,
                ),
                onPressed: () {
                  bookController.toggleFavoriteAudio(audio);
                },
              );
            }),
          ],
        ),
        const SizedBox(height: 40),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              Image.network(
                coverUrl,
                width: 200,
                height: 280,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.black.withOpacity(0.5), Colors.transparent],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 30),
        Text(
          title,
          maxLines: 2,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          description,
          maxLines: 2,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            color: Colors.white70,
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
