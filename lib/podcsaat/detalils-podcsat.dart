import 'dart:ui';

import 'package:app_bocks/podcsaat/controller-podcsat.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:audio_video_progress_bar/audio_video_progress_bar.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';

class PodcastDetailsPage extends StatefulWidget {
  final PodcastModel podcast;

  PodcastDetailsPage({required this.podcast});

  @override
  _PodcastDetailsPageState createState() => _PodcastDetailsPageState();
}

class _PodcastDetailsPageState extends State<PodcastDetailsPage> {
  final AudioPlayer _audioPlayer = AudioPlayer(); // مشغل صوتي خاص بهذا البودكاست
  bool isPlaying = false;
  bool isPaused = false;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
    bool isFavorite = false;  // To track if the podcast is a favorite

  
  @override
  void initState() {
    super.initState();
    _checkIfFavorite();  // Check if the podcast is already favorited

    // الاستماع إلى تدفقات التوقيتات
    _audioPlayer.positionStream.listen((position) {
      setState(() {
        _position = position;
      });
    });

    _audioPlayer.durationStream.listen((duration) {
      setState(() {
        _duration = duration ?? Duration.zero;
      });
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose(); // تأكد من إغلاق المشغل عند الخروج
    super.dispose();
  }
    void _checkIfFavorite() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      final doc = await FirebaseFirestore.instance
          .collection('favorites')
          .doc(user.uid)
          .collection('podcasts')
          .doc(widget.podcast.id)
          .get();
      setState(() {
        isFavorite = doc.exists;
      });
    }
  }
  void _toggleFavorite() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      final favoriteRef = FirebaseFirestore.instance
          .collection('favorites')
          .doc(user.uid)
          .collection('podcasts')
          .doc(widget.podcast.id);

      if (isFavorite) {
        // Remove from favorites
        await favoriteRef.delete();
        setState(() {
          isFavorite = false;
        });
      } else {
        // Add to favorites
        await favoriteRef.set(widget.podcast.toJson());
        setState(() {
          isFavorite = true;
        });
      }
    }
  }

  void playPodcast() async {
    try {
      await _audioPlayer.setUrl(widget.podcast.audioUrl);
      _audioPlayer.play();
      setState(() {
        isPlaying = true;
        isPaused = false;
      });
    } catch (e) {
      print('Error playing podcast: $e');
    }
  }

  void pausePodcast() async {
    await _audioPlayer.pause();
    setState(() {
      isPlaying = false;
      isPaused = true;
    });
  }

  void resumePodcast() async {
    await _audioPlayer.play();
    setState(() {
      isPlaying = true;
      isPaused = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 29, 29, 29),
      appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.white), // تخصيص لون الأيقونات إلى الأبيض
        backgroundColor: Color.fromARGB(255, 29, 29, 29),
        title: Text(widget.podcast.title, style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(widget.podcast.coverUrl),
                        fit: BoxFit.cover,
                        colorFilter: ColorFilter.mode(
                          Colors.black.withOpacity(0.3),
                          BlendMode.darken,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.podcast.title,
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    Text(widget.podcast.description, style: TextStyle(fontSize: 16)),
                    SizedBox(height: 20),
                    ProgressBar(
                      progress: _position,
                      total: _duration,
                      onSeek: (duration) {
                        _audioPlayer.seek(duration);
                      },
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        IconButton(
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            onPressed: _toggleFavorite,
          ),
                        IconButton(
                          icon: Icon(Icons.replay_10),
                          onPressed: () => _audioPlayer.seek(_position - Duration(seconds: 10)),
                        ),
                        CircleAvatar(
                          radius: 35,
                          backgroundColor: Colors.black,
                          child: IconButton(
                            icon: Icon(
                              isPlaying ? Icons.pause : Icons.play_arrow_rounded,
                              color: Colors.white,
                              size: 40,
                            ),
                            onPressed: () {
                              if (isPlaying) {
                                pausePodcast();
                              } else if (isPaused) {
                                resumePodcast();
                              } else {
                                playPodcast();
                              }
                            },
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.forward_10),
                          onPressed: () => _audioPlayer.seek(_position + Duration(seconds: 10)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}