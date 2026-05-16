import 'package:get/instance_manager.dart';
import 'package:todo_app/app_module/signup/controller/signup_screen_controller.dart';

class SignupScreenBinding extends Bindings {
  void dependencies() {
    Get.lazyPut<SignupScreenController>(() => SignupScreenController());
  }
}
