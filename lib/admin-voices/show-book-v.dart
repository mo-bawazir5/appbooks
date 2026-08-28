import 'package:app_bocks/admin-voices/page-update.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:app_bocks/Controller/audioController.dart';

class ss extends StatefulWidget {
  @override
  _ssState createState() => _ssState();
}

class _ssState extends State<ss> {
  final AudioController audioController = Get.put(AudioController());
  final AudioPlayer audioPlayer = AudioPlayer();
  final RxBool isPlaying = false.obs;
 
  @override
  void initState() {
    super.initState();
    audioController.fetchAudios();
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Book Audios'),
      ),
      body: Obx(
        () {
          if (audioController.audios.isEmpty) {
            return Center(child: Text('No audios available'));
          } else {
            return ListView.builder(
              itemCount: audioController.audios.length,
              itemBuilder: (context, index) {
                final audio = audioController.audios[index];
                return Card(
                  child: ListTile(
                    leading: Image.network(audio.coverUrl),
                    title: Text(audio.title),
                    subtitle: Text(audio.description),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Obx(() {
                          return IconButton(
                            icon: Icon(isPlaying.value ? Icons.pause : Icons.play_arrow),
                            onPressed: () async {
                              try {
                                if (isPlaying.value) {
                                  await audioPlayer.pause();
                                  isPlaying.value = false;
                                } else {
                                  await audioPlayer.setUrl(audio.audioUrl);
                                  await audioPlayer.play();
                                  isPlaying.value = true;
                                  audioPlayer.playerStateStream.listen((state) {
                                    if (state.processingState == ProcessingState.completed) {
                                      isPlaying.value = false;
                                    }
                                  });
                                }
                              } catch (e) {
                                print("Error playing audio: $e");
                              }
                            },
                          );
                        }),
                        IconButton(
                          icon: Icon(Icons.edit),
                          onPressed: () {
                            Get.to(() => upup(audio: audio));
                          },
                        ),
                        IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () async {
                            // Confirm deletion
                            bool confirm = await showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text('Delete Audio'),
                                content: Text('Are you sure you want to delete this audio?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.of(context).pop(false),
                                    child: Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.of(context).pop(true),
                                    child: Text('Delete'),
                                  ),
                                ],
                              ),
                            );

                            if (confirm) {
                              await audioController.deleteAudio(audio.id);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
