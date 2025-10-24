import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:meal_app_get/View/Cat_meals.dart';
import 'package:meal_app_get/View/splash_screen.dart';

import 'View/home_screen.dart';
import 'View/signIn_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  GoogleSignIn.instance.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: "/",
      getPages: [
        GetPage(name: "/", page:()=> SplashScreen()),
        GetPage(name: "/signIn", page: ()=> SignInScreen()),
        GetPage(name: "/home", page:()=> HomeScreen()),
        GetPage(name: "/catMealPage", page: ()=> CatMeals(categoryName: '',))

      ],
    );
  }
}

