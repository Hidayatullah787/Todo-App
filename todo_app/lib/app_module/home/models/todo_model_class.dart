class TodoModel {
  final String title;
  final bool done;

  TodoModel({required this.title, required this.done});
  Map<String, dynamic> tojson() {
    return {'title': title, 'done': done};
  }

  factory TodoModel.fromjson(Map<String, dynamic> map) {
    return TodoModel(title: map['title'], done: map['done']);
  }
}
