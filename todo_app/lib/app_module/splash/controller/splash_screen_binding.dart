import 'package:get/get.dart';
import 'package:todo_app/app_module/splash/controller/splash_screen_controller.dart';

class SplashScreenBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put<SplashScreenController>(SplashScreenController());
  }
}
