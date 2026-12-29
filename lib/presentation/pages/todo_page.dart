import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/todo_repository.dart';
import '../cubit/todo_cubit.dart';
import 'todo_view.dart';

/// Cria o [TodoCubit] e o disponibiliza para a tela.
class TodoPage extends StatelessWidget {
  const TodoPage({super.key, required this.repository});

  final TodoRepository repository;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TodoCubit(repository)..loadTodos(),
      child: const TodoView(),
    );
  }
}
