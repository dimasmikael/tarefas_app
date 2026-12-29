import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/todo_cubit.dart';
import '../cubit/todo_state.dart';
import '../widgets/add_todo_dialog.dart';
import '../widgets/todo_tile.dart';

class TodoView extends StatelessWidget {
  const TodoView({super.key});

  Future<void> _addTodo(BuildContext context) async {
    final cubit = context.read<TodoCubit>();
    final text = await showDialog<String>(
      context: context,
      builder: (_) => const AddTodoDialog(),
    );
    if (text != null) await cubit.addTodo(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Minhas Tarefas')),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Nova tarefa',
        onPressed: () => _addTodo(context),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: BlocBuilder<TodoCubit, TodoState>(
          builder: (context, state) => switch (state) {
            TodoLoading() => const Center(
              child: CircularProgressIndicator.adaptive(),
            ),
            TodoFailure() => const _Failure(),
            TodoLoaded(todos: []) => const Center(
              child: Text('Nenhuma tarefa por aqui.'),
            ),
            TodoLoaded() => _TodoList(state: state),
          },
        ),
      ),
    );
  }
}

class _TodoList extends StatelessWidget {
  const _TodoList({required this.state});

  final TodoLoaded state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TodoCubit>();
    final summary = switch (state.pendingCount) {
      0 => 'Tudo concluído',
      1 => '1 tarefa pendente',
      final count => '$count tarefas pendentes',
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Text(summary, style: Theme.of(context).textTheme.titleSmall),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(bottom: 88),
            itemCount: state.todos.length,
            itemBuilder: (context, index) {
              final todo = state.todos[index];
              return TodoTile(
                key: ValueKey(todo.id),
                todo: todo,
                onToggle: () => cubit.toggleCompletion(todo),
                onDelete: () => cubit.deleteTodo(todo),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Failure extends StatelessWidget {
  const _Failure();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Algo deu errado.'),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: context.read<TodoCubit>().loadTodos,
            child: const Text('Tentar novamente'),
          ),
        ],
      ),
    );
  }
}
