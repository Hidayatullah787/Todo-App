import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:todo_app/app_module/home/models/todo_model_class.dart';

class TaskApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  static const String todosPath = '/todos';

  Future<TodoModel> createTask(TodoModel task) async {
    final Uri url = Uri.parse('$baseUrl$todosPath');

    final http.Response response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(task.tojson()),
    );

    if (response.statusCode! >= 200 && response.statusCode! < 300) {
      return TodoModel.fromjson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to create task: ${response.statusCode}');
    }
  }

  Future<List<TodoModel>> getTasks() async {
    final Uri url = Uri.parse('$baseUrl$todosPath');

    final http.Response response = await http.get(
      url,
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode! >= 200 && response.statusCode! < 300) {
      final List<dynamic> decoded = jsonDecode(response.body);

      return decoded
          .map(
            (dynamic item) => TodoModel.fromjson(item as Map<String, dynamic>),
          )
          .toList();
    } else {
      throw Exception('Failed to get tasks: ${response.statusCode}');
    }
  }
}
