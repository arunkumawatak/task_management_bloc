import 'package:track_info/core/todo/domain/todo_model.dart';

class TodoRepository {
  final List<Todo> _todos = [];

  List<Todo> getTodos() => _todos;

  void addTodo(Todo todo) {
    _todos.add(todo);
  }

  void deleteTodo(String id) {
    _todos.removeWhere((todo) => todo.id == id);
  }

  void toggleTodo(String id) {
    final index = _todos.indexWhere((id) => id == id);

    if (index != -1) {
      _todos[index]=_todos[index].copyWith(isCompleted: !_todos[index].isCompleted);
    }
  }
}
