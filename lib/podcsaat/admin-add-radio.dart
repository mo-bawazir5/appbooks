import 'package:app_bocks/podcsaat/admin-show-allradio.dart';
import 'package:app_bocks/podcsaat/controller-radios.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminAddRadioPage extends StatelessWidget {
  final AdminRadioController _controller = Get.put(AdminRadioController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('إضافة إذاعة')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              controller: _controller.radioNameController,
              decoration: InputDecoration(labelText: 'اسم الإذاعة'),
            ),
            SizedBox(height: 16),
            Obx(() {
           return _controller.selectedImage.value == null
                 ? Text('لا توجد صورة محددة')
                  : Image.file(
                _controller.selectedImage.value!,
                    width: 100, // تحديد العرض
                   height: 100, // تحديد الارتفاع
                     fit: BoxFit.cover, // تعيين طريقة التغطية
                   );
                      }),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _controller.pickImage,
              child: Text('اختيار صورة'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _controller.addRadio,
              child: Text('حفظ الإذاعة'),
            ),
             SizedBox(height: 60,),
             ElevatedButton(onPressed: (){
              
              Get.to(() => AdminRadioListPage());

             }, child: Text("اذهب لصفحه التحكم "))
           
          ],
        ),
      ),
    );
  }
}
