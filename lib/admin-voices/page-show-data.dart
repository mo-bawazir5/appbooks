import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:app_bocks/Controller/audioController.dart';
import 'package:app_bocks/Models/audioModel.dart';

class AudioDisplayPage extends StatefulWidget {
  @override
  _AudioDisplayPageState createState() => _AudioDisplayPageState();
}

class _AudioDisplayPageState extends State<AudioDisplayPage> {
  final AudioController audioController = Get.put(AudioController());
  final Map<String, AudioPlayer> audioPlayers = {};
  final Map<String, RxBool> isPlayingMap = {};

  @override
  void initState() {
    super.initState();
    audioController.fetchAudios();
  }

  @override
  void dispose() {
    audioPlayers.values.forEach((player) => player.dispose());
    super.dispose();
  }

  void _playPauseStopAudio(BookAudioModel audio, String action) async {
    final player = audioPlayers.putIfAbsent(audio.id, () => AudioPlayer());
    final isPlaying = isPlayingMap.putIfAbsent(audio.id, () => false.obs);

    try {
      if (action == 'play') {
        if (isPlaying.value) {
          await player.pause();
        } else {
          await player.setUrl(audio.audioUrl);
          await player.play();
          player.playerStateStream.listen((state) {
            if (state.processingState == ProcessingState.completed) {
              isPlaying.value = false;
            }
          });
        }
        isPlaying.value = !isPlaying.value;
      } else if (action == 'stop') {
        await player.stop();
        isPlaying.value = false;
      }
    } catch (e) {
      print("Error controlling audio: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book Audios')),
      body: Obx(
        () {
          if (audioController.audios.isEmpty) {
            return Center(child: Text('No audios available'));
          } else {
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: audioController.audios.map((audio) {
                  final isPlaying = isPlayingMap[audio.id]?.value ?? false;
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: 300,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 5,
                            blurRadius: 7,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.network(
                            audio.coverUrl,
                            height: 150,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  audio.title,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  audio.description,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[700],
                                  ),
                                ),
                                SizedBox(height: 8),
                                Row(
                                  children: [
                                    ElevatedButton(
                                      onPressed: () => _playPauseStopAudio(audio, isPlaying ? 'stop' : 'play'),
                                      child: Text(isPlaying ? 'Stop' : 'Play'),
                                    ),
                                  ],
                                ),
                                Text(
                                  'Audio URL: ${audio.audioUrl}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.blue,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            );
          }
        },
      ),
    );
  }
}
