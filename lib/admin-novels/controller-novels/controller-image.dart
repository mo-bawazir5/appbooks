import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

class ImageNovelsController extends GetxController {
  ImagePicker imagePicker = ImagePicker();

  void pickImage() async {
    final XFile? image =
        await imagePicker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      var uuid = Uuid();
      var fileName = uuid.v1();
      var response = FirebaseStorage.instance.ref().child("ImageNovels/$fileName");
      print(response.storage.ref().getDownloadURL());
    }
  }
}