import 'package:app_bocks/Pages/BookDetails/BookDetails.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/Components/BookCard.dart';
import 'package:app_bocks/Controller/BookController.dart';

class IntrestBooksPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    BookController bookController = Get.find<BookController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('الكتب المثيرة للاهتمام'),
      ),
      body: Obx(
        () => bookController.isFetching.value
            ? Center(child: CircularProgressIndicator())
            : GridView.builder(
                padding: const EdgeInsets.all(10),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // Number of items per row
                  mainAxisSpacing: 10.0, // Vertical spacing between items
                  crossAxisSpacing: 10.0, // Horizontal spacing between items
                  childAspectRatio: 0.7, // Aspect ratio of each item
                ),
                itemCount: bookController.filteredBooks.length,
                itemBuilder: (context, index) {
                  var book = bookController.filteredBooks[index];
                  return BookCard(
                    title: book.title!,
                    author: book.author!,
                    coverUrl: book.coverUrl!,
                    ontap: () {
                      Get.to(BookDetails(book: book));
                    },
                  );
                },
              ),
      ),
    );
  }
}
