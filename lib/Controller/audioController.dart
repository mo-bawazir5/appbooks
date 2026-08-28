import 'dart:io';
import 'package:app_bocks/Models/audioModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:uuid/uuid.dart';

class AudioController extends GetxController {
  var audios = <BookAudioModel>[].obs;
  var isAudioUploading = false.obs;
  var filteredAudios = <BookAudioModel>[].obs;

  final Map<String, AudioPlayer> audioPlayers = {};
  final Map<String, RxBool> isPlayingMap = {};

  @override
  void onInit() {
    super.onInit();
    fetchAudios(); // Fetch audios when the controller is initialized
  }

  @override
  void onClose() {
    super.onClose();
    // Dispose all audio players
    audioPlayers.forEach((key, player) {
      player.dispose();
    });
  }
  void clearSearch() {
  filteredAudios.assignAll(audios);  // إعادة تعيين القائمة إلى جميع الكتب الصوتية
}

  void searchAudios(String query) {
    if (query.isEmpty) {
      filteredAudios.assignAll(audios);
    } else {
      var lowerCaseQuery = query.toLowerCase();
      var filteredResults = audios.where((audio) => audio.title.toLowerCase().contains(lowerCaseQuery)).toList();
      filteredAudios.assignAll(filteredResults);
    }
  }

  Future<void> uploadBookAudio(File imageFile, String title, String description, File audioFile) async {
    try {
      isAudioUploading.value = true;
      var uuid = Uuid();
      var audioId = uuid.v1();

      // Upload image
      var imageRef = FirebaseStorage.instance.ref().child("ImagesAudios/$audioId");
      await imageRef.putFile(imageFile);
      var imageUrl = await imageRef.getDownloadURL();

      // Upload audio
      var audioRef = FirebaseStorage.instance.ref().child("Audios/$audioId");
      await audioRef.putFile(audioFile);
      var audioUrl = await audioRef.getDownloadURL();

      // Create the audio model
      var audio = BookAudioModel(
        id: audioId,
        title: title,
        description: description,
        audioUrl: audioUrl,
        coverUrl: imageUrl,
        length: 0, // Set length appropriately
      );

      await FirebaseFirestore.instance.collection('audios').doc(audioId).set(audio.toJson());
      audios.add(audio);
      isPlayingMap[audioId] = false.obs; // Initialize playback status
    } catch (e) {
      print("Error uploading book audio: $e");
    } finally {
      isAudioUploading.value = false;
    }
  }

  Future<void> fetchAudios() async {
    try {
      var snapshot = await FirebaseFirestore.instance.collection('audios').get();
      var fetchedAudios = snapshot.docs.map((doc) => BookAudioModel.fromJson(doc.data())).toList();
      audios.assignAll(fetchedAudios);
      // Initialize isPlayingMap for each audio
      filteredAudios.assignAll(fetchedAudios); // Initialize filteredAudios
      for (var audio in audios) {
        isPlayingMap.putIfAbsent(audio.id, () => false.obs);
      }
    } catch (e) {
      print("Error fetching audios: $e");
    }
  }

  Future<void> deleteAudio(String audioId) async {
    try {
      // Delete audio from Firestore
      await FirebaseFirestore.instance.collection('audios').doc(audioId).delete();

      // Delete audio from Firebase Storage
      await FirebaseStorage.instance.ref().child("Audios/$audioId").delete();

      // Remove audio from the local list
      audios.removeWhere((audio) => audio.id == audioId);
      isPlayingMap.remove(audioId); // Remove from playback status map
    } catch (e) {
      print("Error deleting audio: $e");
    }
  }

  Future<void> updateBookAudio(
    String audioId,
    String title,
    String description,
    File? imageFile,
    File? audioFile,
  ) async {
    try {
      var audioDoc = FirebaseFirestore.instance.collection('audios').doc(audioId);

      var audioData = {
        'title': title,
        'description': description,
      };

      // Update image if a new one is provided
      if (imageFile != null) {
        var imageRef = FirebaseStorage.instance.ref().child("ImagesAudios/$audioId");
        await imageRef.putFile(imageFile);
        var imageUrl = await imageRef.getDownloadURL();
        audioData['coverUrl'] = imageUrl;
      }

      // Update audio if a new one is provided
      if (audioFile != null) {
        var audioRef = FirebaseStorage.instance.ref().child("Audios/$audioId");
        await audioRef.putFile(audioFile);
        var audioUrl = await audioRef.getDownloadURL();
        audioData['audioUrl'] = audioUrl;
      }

      await audioDoc.update(audioData);

      // Update the local list
      var updatedAudio = audios.firstWhere((audio) => audio.id == audioId);
      updatedAudio.title = title;
      updatedAudio.description = description;
      if (imageFile != null) updatedAudio.coverUrl = audioData['coverUrl']!;
      if (audioFile != null) updatedAudio.audioUrl = audioData['audioUrl']!;

      audios.refresh();
    } catch (e) {
      print("Error updating book audio: $e");
    }
  }

  void playPauseStopAudio(BookAudioModel audio, String action) async {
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
}
