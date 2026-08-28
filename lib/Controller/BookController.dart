import 'dart:io';
import 'dart:typed_data';

import 'package:app_bocks/Config/Messages.dart';
import 'package:app_bocks/Controller/audioController.dart';
import 'package:app_bocks/Models/BookModel.dart';
import 'package:app_bocks/Models/audioModel.dart';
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

class BookController extends GetxController {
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
  var bookData = <BookModel>[].obs;
  var audioData =<BookAudioModel>[].obs ;
  var currentUserBooks = <BookModel>[].obs;
  var filteredBooks = <BookModel>[].obs;
  var filteredAudios = <BookAudioModel>[].obs;
  var favoriteBooks = <BookModel>[].obs;
  var favoriteAudios = <BookAudioModel>[].obs;
    RxList<BookModel> books = <BookModel>[].obs;
    RxString selectedCategory = "".obs;
  RxBool isFetching = false.obs;
    var downloadedBooks = <BookModel>[].obs;
  final AudioController audioController = Get.find<AudioController>();
RxList<BookModel> searchResults = <BookModel>[].obs; // متغير نتائج البحث

  @override
  void onInit() {
    super.onInit();
    getAllBooks();
    getUserFavoriteBooks();
    getDownloadedBooks(); // Add this line
    fetchAllAudios(); // Add this line
     getUserFavoriteAudios(); // Add this line

  }
  void searchBookk(String query) {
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

  
  void searchTrendingBooks(String query) {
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
  
   void downloadBook(BookModel book) async {
    // Here you can add logic to actually download the book to local storage if needed
    await db
        .collection("userDownloads")
        .doc(fAuth.currentUser!.uid)
        .collection("Books")
        .add(book.toJson());
    downloadedBooks.add(book);
    successMessage("Book downloaded to your library");
  }

   void getDownloadedBooks() async {
    downloadedBooks.clear();
    var books = await db
        .collection("userDownloads")
        .doc(fAuth.currentUser!.uid)
        .collection("Books")
        .get();
    for (var book in books.docs) {
      downloadedBooks.add(BookModel.fromJson(book.data()));
    }}

    void removeDownloadedBook(BookModel book) async {
    var downloadsCollection = db
        .collection("userDownloads")
        .doc(fAuth.currentUser!.uid)
        .collection("Books");

    var downloadDoc = await downloadsCollection
        .where("id", isEqualTo: book.id)
        .get();

    for (var doc in downloadDoc.docs) {
      await doc.reference.delete();
    }

    downloadedBooks.remove(book);
  }
 
  
  
  
  void updateBook(String bookId) async {
  var updatedBook = BookModel(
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

  await db.collection("Books").doc(bookId).update(updatedBook.toJson());
  getAllBooks();
  successMessage("Book updated successfully");
  Get.back();
}


  void deleteBook(String bookId) async {
    await db.collection("Books").doc(bookId).delete();
    successMessage("Book deleted successfully");
    getAllBooks();
  }


  void removeFavoriteBook(BookModel book) async {
    var favoritesCollection = db
        .collection("userFavorites")
        .doc(fAuth.currentUser!.uid)
        .collection("Books");

    var favoriteDoc = await favoritesCollection
        .where("id", isEqualTo: book.id)
        .get();

    for (var doc in favoriteDoc.docs) {
      await doc.reference.delete();
    }

    favoriteBooks.remove(book);
  }


  void searchBook(String query) {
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




  void getAllBooks() async {
    isFetching.value = true;
    var booksSnapshot = await db.collection("Books").get();
    bookData.assignAll(booksSnapshot.docs.map((doc) => BookModel.fromJson(doc.data())).toList());
    filteredBooks.assignAll(bookData);
    isFetching.value = false;
  }

  void getUserFavoriteBooks() async {
    favoriteBooks.clear();
    var books = await db
        .collection("userFavorites")
        .doc(fAuth.currentUser!.uid)
        .collection("Books")
        .get();
    for (var book in books.docs) {
      favoriteBooks.add(BookModel.fromJson(book.data()));
    }
    print("Favorite Books Loaded: ${favoriteBooks.length}");
  }


  void toggleFavorite(BookModel book) async {
    var userFavoritesRef = db
        .collection("userFavorites")
        .doc(fAuth.currentUser!.uid)
        .collection("Books");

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

  

  void getUserBook() async {
    currentUserBooks.clear();
    var books = await db
        .collection("userBook")
        .doc(fAuth.currentUser!.uid)
        .collection("Books")
        .get();
    for (var book in books.docs) {
      currentUserBooks.add(BookModel.fromJson(book.data()));
    }
  }

  void pickImage() async {
    isImageUploading.value = true;
    final XFile? image =
        await imagePicker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      uploadImageToFirebase(File(image.path));
    }
    isImageUploading.value = false;
  }

  void uploadImageToFirebase(File image) async {
    var uuid = Uuid();
    var filename = uuid.v1();
    var storageRef = storage.ref().child("Images/$filename");
    var response = await storageRef.putFile(image);
    String downloadURL = await storageRef.getDownloadURL();
    imageUrl.value = downloadURL;
    isImageUploading.value = false;
  }

  void createBook() async {
  isPostUploading.value = true;
  var newBookId = Uuid().v1();
  var newBook = BookModel(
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

  await db.collection("Books").doc(newBookId).set(newBook.toJson());
  addBookInUserDb(newBook);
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
  successMessage("Book added to the db");
  getAllBooks();
  getUserBook();
}


void getBooksByCategory(String category) async {
    isFetching.value = true;
    var booksSnapshot = await FirebaseFirestore.instance
        .collection('Books')
        .where('category', isEqualTo: category)
        .get();
    bookData.assignAll(
    booksSnapshot.docs.map((doc) => BookModel.fromJson(doc.data())).toList(),
  );
  filteredBooks.assignAll(bookData);
  isFetching.value = false;
}



  void pickPDF() async {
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
            await storage.ref().child("Pdf/$fileName").putData(fileBytes);

        final downloadUrl = await response.ref.getDownloadURL();

        pdfUrl.value = downloadUrl;
      }
    }
    isPdfUploading.value = false;
  }

  void addBookInUserDb(BookModel book) async {
    await db
        .collection("userBook")
        .doc(fAuth.currentUser!.uid)
        .collection("Books")
        .add(book.toJson());
    getUserBook();
  }
}
