import 'package:get/instance_manager.dart';
import 'package:todo_app/app_module/home/controller/todo_screen_controller.dart';

class TodoScreenBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put<TodoScreenController>(TodoScreenController());
  }
}
