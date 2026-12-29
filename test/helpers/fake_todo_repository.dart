import 'package:tarefas_app/domain/entities/todo.dart';
import 'package:tarefas_app/domain/repositories/todo_repository.dart';

/// Repositório em memória para os testes.
class FakeTodoRepository implements TodoRepository {
  final todos = <Todo>[];
  bool shouldFail = false;

  void _check() {
    if (shouldFail) throw Exception('falha simulada');
  }

  @override
  Future<List<Todo>> getTodos() async {
    _check();
    return List.of(todos);
  }

  @override
  Future<void> addTodo(Todo todo) async {
    _check();
    todos.add(todo);
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    _check();
    todos[todos.indexWhere((item) => item.id == todo.id)] = todo;
  }

  @override
  Future<void> deleteTodo(Todo todo) async {
    _check();
    todos.removeWhere((item) => item.id == todo.id);
  }
}
