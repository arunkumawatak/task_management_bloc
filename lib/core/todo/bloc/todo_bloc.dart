import 'package:bloc/bloc.dart';
import 'package:track_info/core/todo/bloc/todo_event.dart';
import 'package:track_info/core/todo/bloc/todo_state.dart';
import 'package:track_info/core/todo/data/todo_repository.dart';
import 'package:track_info/core/todo/domain/todo_model.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository todoRepository;
  TodoBloc(this.todoRepository)
    : super(TodoState(todos: todoRepository.getTodos())) {
    on<AddTodo>((event, emit) {
      final todo = Todo(id: DateTime.now().toString(), title: event.title);
      todoRepository.addTodo(todo);
      emit(state.copyWith(todos: List.from(todoRepository.getTodos())));
    });
    on<ToggleTodo>((event, emit) {
      todoRepository.toggleTodo(event.id);
      emit(state.copyWith(todos: List.from(todoRepository.getTodos())));
    });

    on<DeleteTodo>((event, emit) {
      todoRepository.deleteTodo(event.id);
      emit(state.copyWith(todos: List.from(todoRepository.getTodos())));
    });
  }
}
