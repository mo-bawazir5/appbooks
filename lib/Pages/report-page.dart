import 'package:app_bocks/Controller/AuthController.dart';
import 'package:app_bocks/const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReportPage extends StatelessWidget {
  final TextEditingController descriptionController = TextEditingController();
    
  @override
  Widget build(BuildContext context) {
        AuthController authController = Get.put(AuthController());

    return Scaffold(
      appBar: AppBar(
        title: Text("Report an Error"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Email:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Row(
              children: [
                CircleAvatar(
              radius: 25,
             // backgroundColor: Theme.of(context).colorScheme.background,
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: Image.network(
                    authController.auth.currentUser!.photoURL ?? defaultProfile,
                  ))),
                  SizedBox(width: 10,),
                 Text(
                    "${authController.auth.currentUser!.email}",
                      ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              "Description:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            TextField(
              controller: descriptionController,
              maxLines: 5,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Describe the error...",
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
         authController.submitReport(descriptionController.text);
             
              },
              child: Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
