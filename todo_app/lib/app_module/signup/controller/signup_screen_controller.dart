import 'package:flutter/widgets.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:todo_app/app_module/signup/models/signup_model_class.dart';
import 'package:todo_app/utils/localstorage/auth_local_storage.dart';

class SignupScreenController extends GetxController {
  final TextEditingController usernamecontroller = TextEditingController();
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();

  void signup() {
    String username = usernamecontroller.text;
    String email = emailcontroller.text;
    String password = passwordcontroller.text;
    if (username.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        username == null ||
        email == null ||
        password == null) {
      Get.snackbar('Error', "Invalid credential");
      return;
    }
    final SignupModelClass modelClass = SignupModelClass(
      username: username,
      email: email,
      password: password,
    );

    AuthLocalStorage.setData(modelClass);

    Get.snackbar("Successfull", "User signup successfull");
    Get.offNamed('/login');
  }
}
