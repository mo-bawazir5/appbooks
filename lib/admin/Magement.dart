import 'package:app_bocks/Controller/BookController.dart';
import 'package:app_bocks/Models/BookModel.dart';
import 'package:app_bocks/admin-novels/add-page.dart';
import 'package:app_bocks/admin-novels/show-all-novels.dart';
import 'package:app_bocks/admin-voices/add-book-v.dart';
import 'package:app_bocks/admin-voices/show-book-v.dart';
import 'package:app_bocks/admin/add-books.dart';
import 'package:app_bocks/admin/admin.dart';
import 'package:app_bocks/admin/edit-page.dart';
import 'package:app_bocks/admin/show-reports.dart';
import 'package:app_bocks/podcsaat/admin-add-radio.dart';
import 'package:app_bocks/podcsaat/admin-add.dart';
import 'package:app_bocks/podcsaat/admin-show-allradio.dart';
import 'package:app_bocks/podcsaat/admin-show.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ManagementPage extends StatefulWidget {
  @override
  State<ManagementPage> createState() => _ManagementPageState();
}

class _ManagementPageState extends State<ManagementPage> {
    BookController bookController = Get.put(BookController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Management"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 16.0,
          children: [
            ManagementGridTile(
              title: "Admin Show Books",
              icon: Icons.book,
              onTap: () {
                Get.to(AdminShowBooks());
              },
            ),
            ManagementGridTile(
              title: "Edit Book",
              icon: Icons.edit,
              onTap: () {
             //   Get.to(EditBookPage(book: book));
              },
            ),
            ManagementGridTile(
              title: "Show Reports",
              icon: Icons.report,
              onTap: () {
                Get.to(ShowReports());
              },
            ),
            ManagementGridTile(
              title: "Admin Add Books",
              icon: Icons.add_box,
              onTap: () {
                Get.to(AdminAddBooks());
              },
            ),
            Text("-------------------------mangments novels"),
             ManagementGridTile(
              title: "Admin Add novels",
              icon: Icons.add_box,
              onTap: () {
                Get.to(AdminAddNovels());
              },
            ),
            ManagementGridTile(
              title: "Admin show novels",
              icon: Icons.add_box,
              onTap: () {
                Get.to(AdminShowNovels());
              },
            ),
             Text("-------------------------mangments books audios"),

            ManagementGridTile(
              title: "Admin Add books audio",
              icon: Icons.add_box,
              onTap: () {
                Get.to(adad());
              },
            ),
            ManagementGridTile(
              title: "Admin show all boos audios",
              icon: Icons.add_box,
              onTap: () {
                Get.to(ss());
              },
            ),
            Text("-------------------------mangments podcsaat "),
            ManagementGridTile(
              title: "Admin Add podcsaaat",
              icon: Icons.add_box,
              onTap: () {
                Get.to(AdminAddPodcastPage());
              },
            ),
            ManagementGridTile(
              title: "Admin show all podcsaaat",
              icon: Icons.add_box,
              onTap: () {
                Get.to(AdminShowPodcastsPage());
              },
            ),
            Text("mangmmments  اذااع"),
            ManagementGridTile(
              title: "Admin Add edaaah3a",
              icon: Icons.add_box,
              onTap: () {
                Get.to(AdminAddRadioPage());
              },
            ),
            ManagementGridTile(
              title: "Admin show all edaaah3a",
              icon: Icons.add_box,
              onTap: () {
                Get.to(AdminRadioListPage());
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ManagementGridTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const ManagementGridTile({
    Key? key,
    required this.title,
    required this.icon,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50),
            SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
