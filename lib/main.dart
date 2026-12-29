import 'package:flutter/material.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

import 'app.dart';
import 'data/models/todo_isar.dart';
import 'data/repositories/isar_todo_repository.dart';

/// Ponto de composição: o único lugar que conhece a implementação concreta.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final directory = await getApplicationDocumentsDirectory();
  final isar = await Isar.open([TodoIsarSchema], directory: directory.path);

  runApp(TodoApp(repository: IsarTodoRepository(isar)));
}
