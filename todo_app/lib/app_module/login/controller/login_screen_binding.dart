import 'package:get/instance_manager.dart';
import 'package:todo_app/app_module/login/controller/login_screen_controller.dart';

class LoginScreenBinding extends Bindings {
  void dependencies() {
    Get.lazyPut<LoginScreenController>(() => LoginScreenController());
  }
}
