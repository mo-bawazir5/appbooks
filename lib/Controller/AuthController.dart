import 'package:app_bocks/Config/Messages.dart';
import 'package:app_bocks/Pages/Homepage/HomePage.dart';
import 'package:app_bocks/Pages/WelcomePage/WelcomePage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthController extends GetxController {
  RxBool isLoading = false.obs;

  final auth = FirebaseAuth.instance;

  void submitReport(String description) async {
    try {
      await FirebaseFirestore.instance.collection('reports').add({
        'email': auth.currentUser!.email,
        'description': description,
        'timestamp': FieldValue.serverTimestamp(),
      });
      successMessage('Report submitted successfully');
    } catch (e) {
      errorMessage('Failed to submit report: $e');
    }
  }


  void loginWithEmail() async {
    isLoading.value = true;
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      final GoogleSignInAuthentication? googleAuth =
          await googleUser?.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );
      await auth.signInWithCredential(credential);
      successMessage('Login Success');
      Get.offAll(HomePage());
    } catch (ex) {
      print(ex);
      errorMessage("Error ! Try Agin");
    }
    isLoading.value = false;
  }

  void signout() async {
    await auth.signOut();
    successMessage('Logout');
    Get.offAll(WelcomePage());
  }

  Future<void> loginWithEmailAndPassword(String email, String password) async {
    isLoading.value = true;
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
      successMessage('Login Success');
      Get.offAll(HomeView());
    } on FirebaseAuthException catch (e) {
      print('Failed with error code: ${e.code}');
      print(e.message);
      errorMessage(e.code);
    }
    isLoading.value = false;
  }

  Future<void> signupWithEmailPassword(String email, String password) async {
    isLoading.value = true;
    try {
      await auth.createUserWithEmailAndPassword(
          email: email, password: password);
      successMessage('SignUp Success');
      Get.offAll(HomeView());
    } on FirebaseAuthException catch (e) {
      print('Failed with error code: ${e.code}');
      print(e.message);
      errorMessage(e.code);
    }
    isLoading.value = false;
  }
}