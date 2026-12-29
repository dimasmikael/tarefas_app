import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit(this._repository) : super(const TodoLoading());

  final TodoRepository _repository;

  Future<void> loadTodos() => _runAndReload(() async {});

  Future<void> addTodo(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final todo = Todo(id: DateTime.now().microsecondsSinceEpoch, text: trimmed);
    await _runAndReload(() => _repository.addTodo(todo));
  }

  Future<void> toggleCompletion(Todo todo) =>
      _runAndReload(() => _repository.updateTodo(todo.toggleCompletion()));

  Future<void> deleteTodo(Todo todo) =>
      _runAndReload(() => _repository.deleteTodo(todo));

  /// Executa a operação e publica a lista atualizada, ou o estado de falha.
  Future<void> _runAndReload(Future<void> Function() action) async {
    try {
      await action();
      final todos = await _repository.getTodos();
      if (!isClosed) emit(TodoLoaded(todos));
    } catch (error, stackTrace) {
      if (isClosed) return;
      addError(error, stackTrace);
      emit(const TodoFailure());
    }
  }
}
