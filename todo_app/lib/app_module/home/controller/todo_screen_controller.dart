import 'package:get/get.dart';
import 'package:flutter/material.dart';

class TodoScreenController extends GetxController {
  List<Map<String, dynamic>> todos = <Map<String, dynamic>>[].obs;
  TextEditingController taskcontroller = TextEditingController();

  void addTask() {
    if (taskcontroller.text.isEmpty) return;

    todos.add({"title": taskcontroller.text, "done": false});
    taskcontroller.clear();
  }

  void toggleTask(int index) {
    todos[index] = {
      "title": todos[index]["title"],
      "done": !todos[index]["done"],
    };
  }

  void deleteTask(int index) {
    todos.removeAt(index);
  }
}
