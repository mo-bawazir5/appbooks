import 'package:app_bocks/Components/BackButton.dart';
import 'package:app_bocks/Components/BookTile.dart';
import 'package:app_bocks/Controller/AuthController.dart';
import 'package:app_bocks/Controller/BookController.dart';
import 'package:app_bocks/admin-voices/audio-title.dart';
import 'package:app_bocks/admin/Magement.dart';
import 'package:app_bocks/const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../BookDetails/BookDetails.dart';
import 'package:app_bocks/Controller/audioController.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    AuthController authController = Get.put(AuthController());
    BookController bookController = Get.put(BookController());
    AudioController audioController = Get.put(AudioController());

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(ManagementPage());
        },
        child: Icon(
          Icons.add,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 20),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyBackButton(),
                          Text("Profile"),
                          IconButton(
                              onPressed: () {
                                authController.signout();
                              },
                              icon: Icon(Icons.exit_to_app))
                        ],
                      ),
                      SizedBox(height: 60),
                      Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(width: 2)),
                        child: Container(
                          width: 120,
                          height: 120,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Image.network(
                              "${authController.auth.currentUser!.photoURL ?? defaultProfile}",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Text("${authController.auth.currentUser!.displayName ?? "Root User"}"),
                      Text("${authController.auth.currentUser!.email}"),
                    ],
                  ),
                )
              ]),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text("Your Books"),
                    ],
                  ),
                  SizedBox(height: 20),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text("Favorite Books"),
                    ],
                  ),
                  SizedBox(height: 20),
                  Obx(
                    () => Column(
                      children: bookController.favoriteBooks
                          .asMap()
                          .entries
                          .map((entry) {
                            var index = entry.key;
                            var e = entry.value;
                            return Dismissible(
                              key: Key('${e.id}_$index'),
                              direction: DismissDirection.endToStart,
                              onDismissed: (direction) {
                                bookController.removeFavoriteBook(e);
                              },
                              confirmDismiss: (direction) async {
                                return await showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      title: Text("Confirm"),
                                      content: Text("Are you sure you want to delete this book from favorites?"),
                                      actions: <Widget>[
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop(false);
                                          },
                                          child: Text("Cancel"),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop(true);
                                          },
                                          child: Text("Delete"),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              background: Container(
                                color: Colors.red,
                                alignment: Alignment.centerRight,
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: Icon(
                                  Icons.delete,
                                  color: Colors.white,
                                ),
                              ),
                              child: BookTile(
                                title: e.title!,
                                coverUrl: e.coverUrl!,
                                author: e.author!,
                                price: e.price!,
                                rating: e.rating!,
                                totalRating: 12,
                                ontap: () {
                                  Get.to(() => BookDetails(book: e));
                                },
                              ),
                            );
                          })
                          .toList(),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text("Favorite Book Audios"),
                    ],
                  ),
                  SizedBox(height: 20),
                  Obx(
                    () => Column(
                      children: bookController.favoriteAudios
                          .asMap()
                          .entries
                          .map((entry) {
                            var index = entry.key;
                            var e = entry.value;
                            return Dismissible(
                              key: Key('${e.id}_$index'),
                              direction: DismissDirection.endToStart,
                              onDismissed: (direction) {
                                bookController.removeFavoriteAudio(e);
                              },
                              background: Container(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                alignment: AlignmentDirectional.centerEnd,
                                color: Colors.red,
                                child: Icon(
                                  Icons.delete_forever,
                                  color: Colors.white,
                                ),
                              ),
                              child: AudioTile(audio: e),
                            );
                          })
                          .toList()
                          .cast<Widget>(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
