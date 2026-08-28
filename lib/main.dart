import 'package:app_bocks/Config/Themes.dart';
import 'package:app_bocks/Controller/BookController.dart';
import 'package:app_bocks/Controller/audioController.dart';
import 'package:app_bocks/Pages/Homepage/HomePage.dart';
import 'package:app_bocks/Pages/WelcomePage/WelcomePage.dart';
import 'package:app_bocks/Pages/WelcomePage/sp.dart';
import 'package:app_bocks/Pages/WelcomePage/splash.dart';
import 'package:app_bocks/admin-novels/add-page.dart';
import 'package:app_bocks/admin-novels/show-all-novels.dart';
import 'package:app_bocks/admin-voices/page-show-booksaudios.dart';
import 'package:app_bocks/admin-voices/page-show-data.dart';
import 'package:app_bocks/admin-voices/page-update.dart';
import 'package:app_bocks/admin/Magement.dart';
import 'package:app_bocks/podcsaat/admin-add-radio.dart';
import 'package:app_bocks/podcsaat/admin-add.dart';
import 'package:app_bocks/podcsaat/admin-show.dart';
import 'package:app_bocks/podcsaat/controller-podcsat.dart';
import 'package:app_bocks/podcsaat/detalils-podcsat.dart';
import 'package:app_bocks/podcsaat/page-show-radios.dart';
import 'package:app_bocks/podcsaat/show-all.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';

import 'package:get/get_core/src/get_main.dart';

Future<void> main() async {
  Get.put(ThemeController()); //Initialize ThemeControlleris for Light and Dark
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: 'AIzaSyDcF331DP-EkOwgfV0lVY5mtXA_gUBKlBI',
      appId: '1:409291421949:android:f2a4ea7184ef7dd9122694',
      messagingSenderId: '409291421949',
      projectId: 'app-bocks-59394',
      storageBucket: "app-bocks-59394.appspot.com" ,
    ),
  );

  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
        final ThemeController themeController = Get.find<ThemeController>();

    return GetMaterialApp(
      title: 'bokokok',
       theme: ThemeData.light(), // D` efine light theme
      darkTheme: ThemeData.dark(), // Define dark theme
      // themeMode: ThemeMode.light, // Set the initial theme mode
       themeMode: themeController.themeMode.value, // Set the initial theme mode
      initialBinding: HomeBinding(),
     //  theme: lightTheme ,
      home: SplashScreen() ,
    );
  }
}


class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AudioController());
    Get.put(BookController());
    Get.put(PodcastController());
  }
}

//do Getmaterial instad MaterialApp
//ارجع من دقيقه 19 في شي ناقص 
//حق ملف الكولور والتيم انسخه من كود حقه 
//وانسخ حق صفحه ويلكم ن الكود 
//حق المودل جيبه من الكود حقه 