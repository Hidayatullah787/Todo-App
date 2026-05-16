import 'dart:async';
import 'package:get/get.dart';
import 'package:todo_app/app_module/home/views/todo_screen.dart';
import 'package:todo_app/app_module/login/views/login_screen.dart';
import 'package:todo_app/utils/localstorage/auth_local_storage.dart';

class SplashScreenController extends GetxController {
  @override
  void onInit() {
    // TODO: implement initState
    super.onInit();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(Duration(seconds: 3));

    bool isLogged = await AuthLocalStorage.getIsLogged();

    if (isLogged) {
      Get.offNamed('/home');
    } else {
      Get.offNamed('/login');
    }
  }
}
