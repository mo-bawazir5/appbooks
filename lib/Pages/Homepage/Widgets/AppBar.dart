import 'package:app_bocks/Config/Themes.dart';
import 'package:app_bocks/Controller/AuthController.dart';
import 'package:app_bocks/Pages/ProfilePage/ProfilePage.dart';
import 'package:app_bocks/Pages/report-page.dart';
import 'package:app_bocks/const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';


class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    AuthController authController = Get.put(AuthController());
    final ThemeController themeController = Get.put(ThemeController());

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
            onTap: () {
              Scaffold.of(context).openDrawer();
            },
            child: SvgPicture.asset("Assets/Icons/dashboard.svg"
            ,color:Colors.black ,)),
        Text(
          "E-BOOK", style: TextStyle(color: Colors.black,
          fontWeight: FontWeight.bold),
          
        ),
        InkWell(
          onTap: () {
            Get.to(ProfilePage());
          },
          child: CircleAvatar(
              radius: 25,
             // backgroundColor: Theme.of(context).colorScheme.background,
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: Image.network(
                    authController.auth.currentUser!.photoURL ?? defaultProfile,
                    errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.person, size: 50);
                },
                  ))),
        ),

         IconButton(
          icon: Icon(Icons.support,color: Colors.black,),
          onPressed: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text("Support"),
                  content: Text("Connect with team support"),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        Get.to(ReportPage());
                      },
                      child: Text("Report an error"),
                    ),
                  ],
                );
              },
            );
          },
        ),

         IconButton(  //is for change dark and light app 
         color: Colors.black,
              icon: Icon(
                
                themeController.themeMode.value == ThemeMode.light
                    ? Icons.dark_mode
                    : Icons.light_mode,
              ),
              onPressed: () {
                themeController.toggleTheme();
                Get.changeThemeMode(themeController.themeMode.value);
              },
            ),
      ],
    );
  }
}