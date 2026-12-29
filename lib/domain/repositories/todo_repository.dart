import '../entities/todo.dart';

/// Contrato de persistência. A camada de dados fornece a implementação.
abstract interface class TodoRepository {
  Future<List<Todo>> getTodos();

  Future<void> addTodo(Todo todo);

  Future<void> updateTodo(Todo todo);

  Future<void> deleteTodo(Todo todo);
}
