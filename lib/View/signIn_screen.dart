import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meal_app_get/Controller/auth_controller.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final AuthController authController = Get.put(AuthController());
  @override
  Widget build(BuildContext context) {
    return Obx(
      ()=> Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: Colors.transparent,
                radius: 150,
                backgroundImage: AssetImage("assets/login.png"),
              ),
              Text("Taste the joy of every bit.",style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold
              ),),
              SizedBox(height: 60,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 70),
                child: ElevatedButton(

                  onPressed: authController.isLoading.value ? null : authController.signInWithGoogle,
                  child:  authController.isLoading.value
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                      : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Image.asset("assets/google_img.png",height: 30,width: 30,),
                          const Text(
                            "Google Sign In",
                            style:
                            TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
