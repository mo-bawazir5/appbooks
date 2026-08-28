import 'package:app_bocks/Config/Colors.dart';
import 'package:app_bocks/Controller/BookController.dart';
import 'package:app_bocks/Models/BookModel.dart';
import 'package:app_bocks/Pages/BookDetails/BookActionBtn.dart';
import 'package:app_bocks/Pages/BookDetails/HeaderWidget.dart';
import 'package:app_bocks/admin-novels/controller-novels/controller-novel.dart';
import 'package:app_bocks/admin-novels/model-novel/model-novel.dart';
import 'package:app_bocks/admin-novels/pages-novels.dart/NovelDetails/NovelActionBtn.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class NovelDetails extends StatelessWidget {
  final NovelModel book;
  final NovelController novelController = Get.find();

  NovelDetails({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(40), // Adjust height as needed
        child: AppBar(
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                   Color(0xFFFff9719),
                 Color(0xFFFF911A),//خفيف 
                 
                  ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),))),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with image, title, and author
            Stack(
              children: [
                Container(
                  height: 370,
                  decoration: BoxDecoration(
                     gradient: LinearGradient(
            colors: [
               Color(0xFFFF911A),
                         Color(0xFFff721e),
                          Color(0xFFff721e),
                         ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
                  ),
                ),
                Positioned(
                  top: 80,
                  left: 20,
                  right: 20,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          book.coverUrl!,
                          height: 230,
                          width: 160,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book.title!,
                              style: GoogleFonts.cairo(
                              fontSize: 25,
                             color:Colors.white,
                              fontWeight:FontWeight.bold,
                                    ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "By ${book.author!}",
                              style: GoogleFonts.cairo(
                              fontSize: 18,
                             color:Colors.white54,
                              fontWeight:FontWeight.bold,
                                    ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Icon(Icons.star, color: Colors.yellow),
                                const SizedBox(width: 5),
                                Text(
                                  "${book.rating!}/5",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Text(
                                  "${book.pages} pages",
                                  style: GoogleFonts.cairo(
                             color:Colors.white70,
                                    ),
                                ),
                              ],
                            ),
                            Text(
                    "the Author",
                    style: GoogleFonts.cairo(
                              fontSize: 25,
                             color:Colors.white,
                              fontWeight:FontWeight.bold,
                                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    book.aboutAuthor!,
                   style: GoogleFonts.cairo(
                              fontSize: 25,
                             color:Colors.white,
                              fontWeight:FontWeight.bold,
                                    ),
                  ),
                  
                          ],
                        ),
                      ),
                     
                    ],
                  ),
                ),
                
              ],
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // About Book Section
                  Text(
                    "About the Book",
                    style: GoogleFonts.cairo(
                              fontSize: 22,
                              fontWeight:FontWeight.bold,
                                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    book.description!,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // About Author Section
                  Text(
                    "About the Author",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    book.aboutAuthor!,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Action Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                     
                      // Favorite Button
                      Obx(() {
                        bool isFavorite = novelController.favoriteBooks
                            .any((favoriteBook) => favoriteBook.id == book.id);
                        return IconButton(
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? Colors.red : Colors.black,
                            size: 30,
                          ),
                          onPressed: () {
                            novelController.toggleFavoriteNovels(book);
                          },
                        );
                      }),
                       NovelActionBtn(
                      bookUrl: book.bookurl!,
                     ),
                      // Download/Read Button
                      Obx(() {
  bool isDownloaded = novelController.downloadedBooks
      .any((downloadedBook) => downloadedBook.id == book.id);
  return InkWell(
    onTap: () {
      if (!isDownloaded) {
        novelController.downloadNovels(book);
      }
    },
    child: Container(
      height: 43, // ارتفاع الزر
      width: 120, // عرض الزر
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: LinearGradient(
          colors: [
           Colors.green.shade500,
           Colors.green
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ), // التدرج اللوني
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3), // تأثير الظل
          ),
        ],
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isDownloaded ? EvaIcons.book : EvaIcons.download,
              color: Colors.white,
              size: 24, // حجم الأيقونة
            ),
            const SizedBox(width: 8),
            Text(
              isDownloaded ? 'قراءة' : 'تحميل',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}),

                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
