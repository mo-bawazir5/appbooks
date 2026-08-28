import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:http/http.dart' as http;
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
///hereeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee
class PdfNovelController extends GetxController {
  final GlobalKey<SfPdfViewerState> pdfViewerKey = GlobalKey();
  final FlutterTts flutterTts = FlutterTts();
  RxString currentText = ''.obs;
  RxBool isLoading = false.obs;
  RxBool isSpeaking = false.obs;
  RxBool isPaused = false.obs; // To track if TTS is paused
  int currentCharIndex = 0; // To track the current position in the text
  var zoomLevel = 1.0.obs;

  void setZoomLevel(double value) {
    zoomLevel.value = value;
  }

  PdfController() {
    // إعدادات الصوت
    flutterTts.setLanguage("ar"); // تحديد اللغة العربية
    flutterTts.setSpeechRate(0.5); // معدل السرعة
    flutterTts.setPitch(1.0); // درجة الصوت
    flutterTts.setVolume(1.0); // حجم الصوت

    flutterTts.setStartHandler(() {
      isSpeaking.value = true;
      isPaused.value = false;
    });

    flutterTts.setCompletionHandler(() {
      isSpeaking.value = false;
      isPaused.value = false;
    });

    flutterTts.setCancelHandler(() {
      isSpeaking.value = false;
      isPaused.value = false;
    });

    flutterTts.setPauseHandler(() {
      isSpeaking.value = false;
      isPaused.value = true;
    });

    flutterTts.setContinueHandler(() {
      isSpeaking.value = true;
      isPaused.value = false;
    });

    flutterTts.setProgressHandler((String text, int startOffset, int endOffset, String word) {
      currentCharIndex = endOffset; // Track end offset to resume from
    });

    flutterTts.setErrorHandler((message) {
      isSpeaking.value = false;
      isPaused.value = false;
      print("TTS Error: $message");
    });

    // عرض الأصوات المتاحة
    listVoices();
  }

  void listVoices() async {
    List<dynamic> voices = await flutterTts.getVoices;
    for (var voice in voices) {
      print(voice);
    }
  }

  void toggleSpeaking() async {
    if (isSpeaking.value) {
      await flutterTts.pause();
    } else {
      await flutterTts.speak(currentText.value.substring(currentCharIndex));
    }
  }

  void returnToStart() async {
    currentCharIndex = 0;
    await flutterTts.stop();
    await flutterTts.speak(currentText.value);
  }

  Future<void> extractTextFromPdf(String url) async {
    isLoading.value = true;
    try {
      final response = await http.get(Uri.parse(url));
      final document = PdfDocument(inputBytes: response.bodyBytes);
      final textExtractor = PdfTextExtractor(document);
      currentText.value = textExtractor.extractText();
      currentCharIndex = 0; // Reset the index when new text is extracted
    } catch (e) {
      print("Error extracting text: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
