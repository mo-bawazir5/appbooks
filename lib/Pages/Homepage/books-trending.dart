import 'package:app_bocks/Pages/BookDetails/BookDetails.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/Components/BookCard.dart';
import 'package:app_bocks/Controller/BookController.dart';
import 'package:google_fonts/google_fonts.dart';

class TrendingBooksPage extends StatelessWidget {
  final BookController bookController = Get.find<BookController>();
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // إعادة تعيين قائمة الكتب عند الرجوع للخلف
        bookController.filteredBooks.assignAll(bookController.bookData);
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "الكتب المتداولة",
            style: GoogleFonts.cairo(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.deepOrangeAccent, // لون حديث للأعلى
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: 'البحث عن كتب...',
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: Colors.grey[200], // خلفية لمدخل النص
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (value) {
                  bookController.searchTrendingBooks(value);
                },
              ),
            ),
            Expanded(
              child: Obx(
                () => bookController.isFetching.value
                    ? Center(child: CircularProgressIndicator())
                    : GridView.builder(
                        padding: const EdgeInsets.all(10),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, // عدد العناصر في كل صف
                          mainAxisSpacing: 15.0, // المسافة العمودية بين العناصر
                          crossAxisSpacing: 15.0, // المسافة الأفقية بين العناصر
                          childAspectRatio: 0.7, // نسبة العرض إلى الارتفاع لكل عنصر
                        ),
                        itemCount: bookController.filteredBooks.length,
                        itemBuilder: (context, index) {
                          var book = bookController.filteredBooks[index];
                          return GestureDetector(
                            onTap: () {
                              Get.to(BookDetails(book: book));
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15.0),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 10,
                                    offset: Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.vertical(top: Radius.circular(15.0)),
                                    child: Image.network(
                                      book.coverUrl!,
                                      height: 180,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          book.title!,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.cairo(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        SizedBox(height: 5),
                                        Text(
                                          book.author!,
                                          style: GoogleFonts.cairo(
                                            fontSize: 14,
                                            color: Colors.grey[600],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
