import 'package:track_info/core/todo/domain/todo_model.dart';

class TodoState {
  final List<Todo> todos;
  TodoState({required this.todos});

  TodoState copyWith({List<Todo>? todos}) {
    return TodoState(todos: todos ?? this.todos);
  }
}
