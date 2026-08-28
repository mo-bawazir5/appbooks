import 'package:app_bocks/Controller/AuthController.dart';
import 'package:app_bocks/Controller/BookController.dart';
import 'package:app_bocks/Pages/Homepage/HomePage.dart';
import 'package:app_bocks/Pages/Homepage/favorites-books-page.dart';
import 'package:app_bocks/Pages/Homepage/library-books-page.dart';
import 'package:app_bocks/Pages/Homepage/settings-page.dart';
import 'package:app_bocks/const.dart';
import 'package:app_bocks/podcsaat/ppppp.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class MyDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    AuthController authController = Get.put(AuthController());
    BookController bookController = Get.put(BookController());
    
    return Drawer(

      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            padding: EdgeInsets.all(1),
            decoration: BoxDecoration(
              gradient: LinearGradient(
            colors: [Colors.orange, Colors.red],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
              
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(width: 2, color: Colors.white),
                  ),
                  child: Container(
                    width: 80,
                    height: 80,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.network(
                        "${authController.auth.currentUser!.photoURL ?? defaultProfile}",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "${authController.auth.currentUser!.displayName ?? "Root User"}",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
                Text(
                  "${authController.auth.currentUser!.email}",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text(
              "الرئيسية",
              style: GoogleFonts.cairo(
                fontSize: 15,
              ),
            ),
            onTap: () {
              Navigator.pop(context); // لإغلاق الدروار
              Get.to(HomePage()); // الانتقال إلى صفحة الرئيسية
            },
          ),
          SizedBox(height: 20),
          ListTile(
            leading: Icon(EvaIcons.book),
            title: Text(
              "المكتبة",
              style: GoogleFonts.cairo(
                fontSize: 15,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Get.to(LibraryPage());
            },
          ),
          SizedBox(height: 20),
          ListTile(
            leading: Icon(Icons.favorite),
            title: Text(
              "مفضلة الكتب" ,
              style: GoogleFonts.cairo(
                fontSize: 15,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Get.to(FavoriteBooksPage());
            },
          ),
          SizedBox(height: 20),
          ListTile(
            leading: Icon(Icons.favorite),
            title: Text(
              "مفضلة البودكسات" ,
              style: GoogleFonts.cairo(
                fontSize: 15,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Get.to(FavoritesPage()); //favooorites podcsaat
            },
          ),
          SizedBox(height: 20),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text(
              "الاعدادات",
              style: GoogleFonts.cairo(
                fontSize: 15,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Get.to(SettingsPage());
            },
          ),
          SizedBox(height: 20),
          ListTile(
            leading: Icon(Icons.exit_to_app),
            title: Text(
              "الخروج",
              style: GoogleFonts.cairo(
                fontSize: 15,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              authController.signout();
            },
          ),
        ],
      ),
    );
  }
}
