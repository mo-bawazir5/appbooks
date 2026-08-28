import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/Components/BookCard.dart';
import 'package:app_bocks/Controller/BookController.dart';
import 'package:app_bocks/Pages/BookDetails/BookDetails.dart';

class LoveStoryPage extends StatelessWidget {
  const LoveStoryPage({Key? key});

  @override
  Widget build(BuildContext context) {
    BookController bookController = Get.put(BookController());

    // Load books for 'Love Story' category when the page initializes
    bookController.getBooksByCategory('Love Story');

    TextEditingController searchController = TextEditingController();

    searchController.addListener(() {
      bookController.searchBook(searchController.text);
    });

    return Scaffold(
      appBar: AppBar(
        title: Text('Love Story Books'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search for a book...',
                filled: true,
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (bookController.isFetching.value) {
                return Center(child: CircularProgressIndicator());
              }
               return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // Adjust the number of columns as needed
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.7,
                ),
                itemCount: bookController.filteredBooks.length,
                itemBuilder: (context, index) {
                  final book = bookController.filteredBooks[index];
                  return BookCard(
                    title: book.title!,
                    author: book.author!,
                    coverUrl: book.coverUrl!,
                    ontap: () {
                      // Handle book tap
                      Get.to(BookDetails(book: book));
                    },
                  );
                },
              );
              
            }),
          ),
        ],
      ),
    );
  }
}
