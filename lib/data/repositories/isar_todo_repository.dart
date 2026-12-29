import 'package:isar_community/isar.dart';

import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import '../models/todo_isar.dart';

class IsarTodoRepository implements TodoRepository {
  const IsarTodoRepository(this._db);

  final Isar _db;

  @override
  Future<List<Todo>> getTodos() async {
    final models = await _db.todoIsars.where().findAll();
    return models.map((model) => model.toDomain()).toList();
  }

  @override
  Future<void> addTodo(Todo todo) => _put(todo);

  @override
  Future<void> updateTodo(Todo todo) => _put(todo);

  @override
  Future<void> deleteTodo(Todo todo) =>
      _db.writeTxn(() => _db.todoIsars.delete(todo.id));

  Future<void> _put(Todo todo) =>
      _db.writeTxn(() => _db.todoIsars.put(TodoIsar.fromDomain(todo)));
}
