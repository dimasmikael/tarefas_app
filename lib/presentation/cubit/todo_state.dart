import '../../domain/entities/todo.dart';

/// Estados possíveis da lista de tarefas.
sealed class TodoState {
  const TodoState();
}

final class TodoLoading extends TodoState {
  const TodoLoading();
}

final class TodoLoaded extends TodoState {
  const TodoLoaded(this.todos);

  final List<Todo> todos;

  int get pendingCount => todos.where((todo) => !todo.isCompleted).length;
}

final class TodoFailure extends TodoState {
  const TodoFailure();
}
