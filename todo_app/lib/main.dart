import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:todo_app/app_module/home/controller/todo_screen_binding.dart';
import 'package:todo_app/app_module/home/views/todo_screen.dart';
import 'package:todo_app/app_module/login/controller/login_screen_binding.dart';
import 'package:todo_app/app_module/login/views/login_screen.dart';
import 'package:todo_app/app_module/signup/controller/signup_screen_binding.dart';
import 'package:todo_app/app_module/signup/views/signup_screen.dart';
import 'package:todo_app/app_module/splash/controller/splash_screen_binding.dart';
import 'package:todo_app/app_module/splash/views/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      getPages: [
        GetPage(
          name: '/splash',
          page: () => SplashScreen(),
          binding: SplashScreenBinding(),
        ),
        GetPage(
          name: '/login',
          page: () => LoginScreen(),
          binding: LoginScreenBinding(),
        ),
        GetPage(
          name: '/signup',
          page: () => SignupScreen(),
          binding: SignupScreenBinding(),
        ),
        GetPage(
          name: '/home',
          page: () => TodoScreen(),
          binding: TodoScreenBinding(),
        ),
      ],
    );
  }
}
