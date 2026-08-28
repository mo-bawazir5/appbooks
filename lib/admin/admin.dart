import 'package:app_bocks/admin/edit-page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/Controller/BookController.dart';

class AdminShowBooks extends StatelessWidget {
  const AdminShowBooks({super.key});

  @override
  Widget build(BuildContext context) {
    BookController bookController = Get.put(BookController());

    return Scaffold(
      appBar: AppBar(
        title: Text("Admin Page"),
      ),
      body: Obx(() {
        if (bookController.isFetching.value) {
          return Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          itemCount: bookController.bookData.length,
          itemBuilder: (context, index) {
            var book = bookController.bookData[index];
            return ListTile(
              title: Text(book.title!),
              subtitle: Text(book.author!),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.edit),
                    onPressed: () {
                      Get.to(EditBookPage(book: book));
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      bookController.deleteBook(book.id!);
                    },
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
