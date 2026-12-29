import 'package:isar_community/isar.dart';
import 'package:tarefas_app/data/models/isar_todo.dart';
import 'package:tarefas_app/domain/repositoy/todo_repo.dart';

import '../../domain/models/todo.dart';

class IsarTodoRepo implements TodoRepo {
  final Isar db;

  IsarTodoRepo(this.db);

  @override
  Future<List<Todo>> getTodos() async {
    final todos = await db.todoIsars.where().findAll();

    return todos.map((todoIsar) => todoIsar.toDomain()).toList();
  }

  @override
  Future<void> addTodo(Todo newTodo) async {
    final todoIsar = TodoIsar.fromDomain(newTodo);

    return await db.writeTxn(() => db.todoIsars.put(todoIsar));
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    final todoIsar = TodoIsar.fromDomain(todo);
    return await db.writeTxn(() => db.todoIsars.put(todoIsar));
  }

  @override
  Future<void> deleteTodo(Todo todo) async {
    final todoIsar = TodoIsar.fromDomain(todo);
    return await db.writeTxn(() => db.todoIsars.delete(todoIsar.id));
  }
}
