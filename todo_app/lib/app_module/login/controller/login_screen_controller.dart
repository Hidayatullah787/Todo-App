import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:todo_app/utils/localstorage/auth_local_storage.dart';

class LoginScreenController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  void login() {
    Get.offNamed('/home');
  }

  Future<void> logintextbtn() async {
    Get.toNamed('/signup');
  }

  Future<void> isLogIn() async {
    String email = emailController.text;
    String password = passwordController.text;
    if (email.isEmpty ||
        password.isEmpty ||
        email == null ||
        password == null) {
      Get.snackbar(
        "Error",
        "Invalid Credential",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final bool isValidUser = await AuthLocalStorage.checkLogin(email, password);
    if (isValidUser) {
      await AuthLocalStorage.setIsLogged(true);
      Get.snackbar(
        "Successfull",
        "Login Successfully",
        snackPosition: SnackPosition.BOTTOM,
      );
      Get.offNamed('/home');
    } else {
      Get.snackbar(
        "Error",
        "Invalid Credential",
        snackPosition: SnackPosition.TOP,
      );
    }
  }
}
