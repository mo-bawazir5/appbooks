import 'package:app_bocks/Controller/AuthController.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ShowReports extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    AuthController authController = Get.put(AuthController());

    return Scaffold(
      appBar: AppBar(
        title: Text("Admin Reports"),
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('reports').orderBy('timestamp', descending: true).snapshots(),
        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text("No reports found."));
          }
          return ListView(
            padding: EdgeInsets.all(16),
            children: snapshot.data!.docs.map((doc) {
              return Dismissible(
                key: Key(doc.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (direction) async {
                  // Remove the item from Firebase
                  await FirebaseFirestore.instance.collection('reports').doc(doc.id).delete();
                  // Show a snackbar
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Report deleted")),
                  );
                },
                child: Card(
                  child: ListTile(
                    title: Text(doc['email'] ?? 'No email'),
                    subtitle: Text(doc['description'] ?? 'No description'),
                    trailing: Text(
                      (doc['timestamp'] != null)
                          ? (doc['timestamp'] as Timestamp).toDate().toString()
                          : 'No timestamp',
                    ),
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
