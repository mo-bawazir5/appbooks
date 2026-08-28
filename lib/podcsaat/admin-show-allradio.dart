import 'package:app_bocks/podcsaat/admin-edit-radio.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/podcsaat/controller-radios.dart';

class AdminRadioListPage extends StatelessWidget {
  final AdminRadioController _controller = Get.find<AdminRadioController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('قائمة الإذاعات')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('radios').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('حدث خطأ أثناء تحميل البيانات.'));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text('لا توجد إذاعات حالياً.'));
          }

          final radios = snapshot.data!.docs;

          return ListView.builder(
            itemCount: radios.length,
            itemBuilder: (context, index) {
              final radioData = radios[index].data() as Map<String, dynamic>;
              final radioName = radioData['name'];
              final imageUrl = radioData['imageUrl'];
              final documentId = radios[index].id;

              return ListTile(
                leading: imageUrl != null
                    ? Image.network(
                        imageUrl,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      )
                    : Icon(Icons.radio),
                title: Text(radioName),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.edit, color: Colors.blue),
                      onPressed: () {
                        // انتقل إلى صفحة التعديل
                        Get.to(() => AdminEditRadioPage(documentId: documentId));
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _controller.confirmAndDeleteRadio(documentId),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
