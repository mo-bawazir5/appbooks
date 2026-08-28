import 'package:app_bocks/admin-novels/controller-novels/controller-novel.dart';
import 'package:app_bocks/admin-novels/edit-page.dart';
import 'package:app_bocks/admin/edit-page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/Controller/BookController.dart';

class AdminShowNovels extends StatelessWidget {
  const AdminShowNovels({super.key});

  @override
  Widget build(BuildContext context) {
    NovelController novelController = Get.put(NovelController());

    return Scaffold(
      appBar: AppBar(
        title: Text("Admin Page novels"),
      ),
      body: Obx(() {
        if (novelController.isFetching.value) {
          return Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          itemCount: novelController.bookData.length,
          itemBuilder: (context, index) {
            var book = novelController.bookData[index];
            return ListTile(
              title: Text(book.title!),
              subtitle: Text(book.author!),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.edit),
                    onPressed: () {
                      Get.to(EditNovelPage(book: book));
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      novelController.deleteNovels(book.id!);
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
