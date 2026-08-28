import 'dart:io';
import 'dart:typed_data';

import 'package:app_bocks/Config/Messages.dart';
import 'package:app_bocks/Controller/audioController.dart';
import 'package:app_bocks/Models/audioModel.dart';
import 'package:app_bocks/admin-novels/model-novel/model-novel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

class NovelController extends GetxController {
  TextEditingController title = TextEditingController();
  TextEditingController des = TextEditingController();
  TextEditingController auth = TextEditingController();
  TextEditingController aboutAuth = TextEditingController();
  TextEditingController pages = TextEditingController();
  TextEditingController audioLen = TextEditingController();
  TextEditingController language = TextEditingController();
  TextEditingController price = TextEditingController();
  ImagePicker imagePicker = ImagePicker();
  final storage = FirebaseStorage.instance;
  final db = FirebaseFirestore.instance;
  final fAuth = FirebaseAuth.instance;
  RxString imageUrl = "".obs;
  RxString pdfUrl = "".obs;
  int index = 0;
  RxBool isImageUploading = false.obs;
  RxBool isPdfUploading = false.obs;
  RxBool isPostUploading = true.obs;
  var bookData = <NovelModel>[].obs;
  var audioData =<BookAudioModel>[].obs ;
  var currentUserBooks = <NovelModel>[].obs;
  var filteredBooks = <NovelModel>[].obs;
  var filteredAudios = <BookAudioModel>[].obs;
  var favoriteBooks = <NovelModel>[].obs;
  var favoriteAudios = <BookAudioModel>[].obs;
    RxList<NovelModel> books = <NovelModel>[].obs;
    RxString selectedCategory = "".obs;
  RxBool isFetching = false.obs;
    var downloadedBooks = <NovelModel>[].obs;
  final AudioController audioController = Get.find<AudioController>();
RxList<NovelModel> searchResults = <NovelModel>[].obs; // متغير نتائج البحث

  @override
  void onInit() {
    super.onInit();
    getAllNovels();
    getUserFavoriteNovels();
    getDownloadedNovels(); // Add this line
    fetchAllAudios(); // Add this line
     getUserFavoriteAudios(); // Add this line

  }
  void searchNovelss(String query) {
  searchResults.value = books.where((book) =>
      book.title!.toLowerCase().contains(query.toLowerCase())).toList();
}


  void toggleFavoriteAudio(BookAudioModel audio) async {
    var userFavoritesRef = db
        .collection("userFavorites")
        .doc(fAuth.currentUser!.uid)
        .collection("Audios");

    var favoriteDoc = await userFavoritesRef
        .where("id", isEqualTo: audio.id)
        .get();

    if (favoriteDoc.docs.isNotEmpty) {
      for (var doc in favoriteDoc.docs) {
        await doc.reference.delete();
      }
      favoriteAudios.removeWhere((a) => a.id == audio.id);
      successMessage("Removed from favorites");
    } else {
      await userFavoritesRef.add(audio.toJson());
      favoriteAudios.add(audio);
      successMessage("Added to favorites");
    }
  }
void getUserFavoriteAudios() async {
    favoriteAudios.clear();
    var audios = await db
        .collection("userFavorites")
        .doc(fAuth.currentUser!.uid)
        .collection("Audios")
        .get();
    for (var audio in audios.docs) {
      favoriteAudios.add(BookAudioModel.fromJson(audio.data()));
    }
    print("Favorite Audios Loaded: ${favoriteAudios.length}");
  }

  void removeFavoriteAudio(BookAudioModel audio) async {
    var userFavoritesRef = db
        .collection("userFavorites")
        .doc(fAuth.currentUser!.uid)
        .collection("Audios");

    var favoriteDoc = await userFavoritesRef
        .where("id", isEqualTo: audio.id)
        .get();

    for (var doc in favoriteDoc.docs) {
      await doc.reference.delete();
    }

    favoriteAudios.removeWhere((a) => a.id == audio.id);
    successMessage("Removed from favorite audios");
  }

  
  void searchTrendingNovels(String query) {
  if (query.isEmpty) {
    filteredBooks.assignAll(bookData);
  } else {
    var lowerCaseQuery = query.toLowerCase();
    var bookResults = bookData.where((book) => book.title!.toLowerCase().contains(lowerCaseQuery)).toList();
    filteredBooks.assignAll(bookResults);
  }
}

  void fetchAllAudios() async {
    await audioController.fetchAudios();
    filteredAudios.assignAll(audioController.audios);
  }
  ////////////////////////////////////////////////////voices 
  
  //////////////////////////////////////////////////////////////
  
   void downloadNovels(NovelModel book) async {
    // Here you can add logic to actually download the book to local storage if needed
    await db
        .collection("userDownloads")
        .doc(fAuth.currentUser!.uid)
        .collection("Novels")
        .add(book.toJson());
    downloadedBooks.add(book);
    successMessage("Novels downloaded to your library");
  }

   void getDownloadedNovels() async {
    downloadedBooks.clear();
    var books = await db
        .collection("userDownloads")
        .doc(fAuth.currentUser!.uid)
        .collection("Novels")
        .get();
    for (var book in books.docs) {
      downloadedBooks.add(NovelModel.fromJson(book.data()));
    }}

    void removeDownloadedNovels(NovelModel book) async {
    var downloadsCollection = db
        .collection("userDownloads")
        .doc(fAuth.currentUser!.uid)
        .collection("Novels");

    var downloadDoc = await downloadsCollection
        .where("id", isEqualTo: book.id)
        .get();

    for (var doc in downloadDoc.docs) {
      await doc.reference.delete();
    }

    downloadedBooks.remove(book);
  }
 
  
  
  
  void updateNovels(String bookId) async {
  var updatedBook = NovelModel(
    id: bookId,
    title: title.text,
    description: des.text,
    coverUrl: imageUrl.value.isEmpty ? null : imageUrl.value,
    bookurl: pdfUrl.value.isEmpty ? null : pdfUrl.value,
    author: auth.text,
    aboutAuthor: aboutAuth.text,
    price: int.parse(price.text),
    pages: int.parse(pages.text),
    language: language.text,
    audioLen: audioLen.text,
    audioUrl: "",
    rating: "",
    category: selectedCategory.value,
  );

  await db.collection("Novels").doc(bookId).update(updatedBook.toJson());
  getAllNovels();
  successMessage("Novels updated successfully");
  Get.back();
}


  void deleteNovels(String bookId) async {
    await db.collection("Novels").doc(bookId).delete();
    successMessage("Novels deleted successfully");
    getAllNovels();
  }


  void removeFavoriteNovels(NovelModel book) async {
    var favoritesCollection = db
        .collection("userFavorites")
        .doc(fAuth.currentUser!.uid)
        .collection("Novels");

    var favoriteDoc = await favoritesCollection
        .where("id", isEqualTo: book.id)
        .get();

    for (var doc in favoriteDoc.docs) {
      await doc.reference.delete();
    }

    favoriteBooks.remove(book);
  }


  void searchNovels(String query) {
  if (query.isEmpty) {
    filteredBooks.assignAll(bookData);
    filteredAudios.assignAll(audioController.audios);
  } else {
    var lowerCaseQuery = query.toLowerCase();

    // Filter books
    var bookResults = bookData.where((book) => book.title!.toLowerCase().contains(lowerCaseQuery)).toList();

    // Filter audios
    var audioResults = audioController.audios.where((audio) => audio.title.toLowerCase().contains(lowerCaseQuery)).toList();

    filteredBooks.assignAll(bookResults);
    filteredAudios.assignAll(audioResults);
  }
}




  void getAllNovels() async {
    isFetching.value = true;
    var booksSnapshot = await db.collection("Novels").get();
    bookData.assignAll(booksSnapshot.docs.map((doc) => NovelModel.fromJson(doc.data())).toList());
    filteredBooks.assignAll(bookData);
    isFetching.value = false;
  }

  void getUserFavoriteNovels() async {
    favoriteBooks.clear();
    var books = await db
        .collection("userFavorites")
        .doc(fAuth.currentUser!.uid)
        .collection("Novels")
        .get();
    for (var book in books.docs) {
      favoriteBooks.add(NovelModel.fromJson(book.data()));
    }
    print("Favorite Novels Loaded: ${favoriteBooks.length}");
  }


  void toggleFavoriteNovels(NovelModel book) async {
    var userFavoritesRef = db
        .collection("userFavorites")
        .doc(fAuth.currentUser!.uid)
        .collection("Novels");

    var favoriteDoc = await userFavoritesRef
        .where("id", isEqualTo: book.id)
        .get();

    if (favoriteDoc.docs.isNotEmpty) {
      for (var doc in favoriteDoc.docs) {
        await doc.reference.delete();
      }
      favoriteBooks.removeWhere((b) => b.id == book.id);
      successMessage("Removed from favorites");
    } else {
      await userFavoritesRef.add(book.toJson());
      favoriteBooks.add(book);
      successMessage("Added to favorites");
    }
  }

  

  void getUserNovels() async {
    currentUserBooks.clear();
    var books = await db
        .collection("userNovels")
        .doc(fAuth.currentUser!.uid)
        .collection("Novels")
        .get();
    for (var book in books.docs) {
      currentUserBooks.add(NovelModel.fromJson(book.data()));
    }
  }

  void pickImageNovels() async {
    isImageUploading.value = true;
    final XFile? image =
        await imagePicker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      uploadImageNovelsToFirebase(File(image.path));
    }
    isImageUploading.value = false;
  }

  void uploadImageNovelsToFirebase(File image) async {
    var uuid = Uuid();
    var filename = uuid.v1();
    var storageRef = storage.ref().child("ImagesNovels/$filename");
    var response = await storageRef.putFile(image);
    String downloadURL = await storageRef.getDownloadURL();
    imageUrl.value = downloadURL;
    isImageUploading.value = false;
  }

  void createNovels() async {
  isPostUploading.value = true;
  var newBookId = Uuid().v1();
  var newBook = NovelModel(
    id: newBookId,
    title: title.text,
    description: des.text,
    coverUrl: imageUrl.value,
    bookurl: pdfUrl.value,
    author: auth.text,
    aboutAuthor: aboutAuth.text,
    price: int.parse(price.text),
    pages: int.parse(pages.text),
    language: language.text,
    audioLen: audioLen.text,
    audioUrl: "",
    rating: "",
    category: selectedCategory.value,
    
  );

  await db.collection("Novels").doc(newBookId).set(newBook.toJson());
  addNovelsInUserDb(newBook);
  isPostUploading.value = false;
  title.clear();
  des.clear();
  aboutAuth.clear();
  pages.clear();
  language.clear();
  audioLen.clear();
  auth.clear();
  price.clear();
  imageUrl.value = "";
  pdfUrl.value = "";
  successMessage("Novels added to the db");
  getAllNovels();
  getUserNovels();
}


void getNovelsByCategory(String category) async {
    isFetching.value = true;
    var booksSnapshot = await FirebaseFirestore.instance
        .collection('Novels')
        .where('category', isEqualTo: category)
        .get();
    bookData.assignAll(
    booksSnapshot.docs.map((doc) => NovelModel.fromJson(doc.data())).toList(),
  );
  filteredBooks.assignAll(bookData);
  isFetching.value = false;
}



  void pickPDFNovels() async {
    isPdfUploading.value = true;
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (result != null) {
      File file = File(result.files.first.path!);

      if (file.existsSync()) {
        Uint8List fileBytes = await file.readAsBytes();
        String fileName = result.files.first.name;

        final response =
            await storage.ref().child("PdfNovels/$fileName").putData(fileBytes);

        final downloadUrl = await response.ref.getDownloadURL();

        pdfUrl.value = downloadUrl;
      }
    }
    isPdfUploading.value = false;
  }

  void addNovelsInUserDb(NovelModel book) async {
    await db
        .collection("userNovels")
        .doc(fAuth.currentUser!.uid)
        .collection("Novels")
        .add(book.toJson());
    getUserNovels();
  }
}
