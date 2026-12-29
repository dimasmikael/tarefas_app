import 'package:isar_community/isar.dart';

import '../../domain/entities/todo.dart';

part 'todo_isar.g.dart';

/// Representação de [Todo] no banco Isar.
@collection
class TodoIsar {
  Id id = Isar.autoIncrement;
  late String text;
  late bool isCompleted;

  static TodoIsar fromDomain(Todo todo) => TodoIsar()
    ..id = todo.id
    ..text = todo.text
    ..isCompleted = todo.isCompleted;

  Todo toDomain() => Todo(id: id, text: text, isCompleted: isCompleted);
}
