import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../api/todo_api.dart';
import '../../models/todo.dart';
import 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(const TodoState());

  Future<void> load() async {
    emit(state.copyWith(loading: true));
    try {
      final fetched = await fetchTodos();
      emit(TodoState(todos: fetched, loading: false));
    } catch (_) {
      emit(state.copyWith(loading: false));
    }
  }

  void add(String title) {
    if (title.trim().isEmpty) return;
    final newTodo = Todo(
      userId: 1,
      id: Random().nextInt(99999),
      title: title.trim(),
      completed: false,
    );
    emit(state.copyWith(todos: [...state.todos, newTodo]));
  }

  void toggle(int id) {
    emit(
      state.copyWith(
        todos: [
          for (final t in state.todos)
            if (t.id == id) t.copyWith(completed: !t.completed) else t,
        ],
      ),
    );
  }

  void remove(int id) {
    emit(
      state.copyWith(
        todos: state.todos.where((t) => t.id != id).toList(),
      ),
    );
  }
}