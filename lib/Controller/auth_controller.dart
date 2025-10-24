import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../Services/google_signIn_service.dart';

class AuthController extends GetxController{
  final _authServices = AuthServices();

  var isLoading= false.obs;


  Future<void> signInWithGoogle()async{
    try{
      isLoading(true);
      UserCredential userCredential = await _authServices.signInWithGoogle();
      if (userCredential.user !=null){

        Get.snackbar("success", "Signed In Successful ${userCredential.user?.displayName}");

        Get.offAllNamed("/home");
      }
    }catch(e){
      log(e.toString(),name: "SignIn Failed");
      Get.snackbar("failed", "Sign In failed : ${e.toString()} ");
    }finally{
      isLoading(false);
    }
  }


  Future<void> signOut()async{
    _authServices.signOut();
    Get.offAllNamed("/signIn");
  }

}