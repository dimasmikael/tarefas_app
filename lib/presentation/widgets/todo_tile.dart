import 'package:flutter/material.dart';

import '../../domain/entities/todo.dart';

class TodoTile extends StatelessWidget {
  const TodoTile({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onDelete,
  });

  final Todo todo;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ListTile(
      onTap: onToggle,
      leading: Checkbox(value: todo.isCompleted, onChanged: (_) => onToggle()),
      title: Text(
        todo.text,
        style: todo.isCompleted
            ? TextStyle(
                decoration: TextDecoration.lineThrough,
                color: colors.outline,
              )
            : null,
      ),
      trailing: IconButton(
        tooltip: 'Excluir tarefa',
        onPressed: onDelete,
        icon: const Icon(Icons.delete_outline),
      ),
    );
  }
}
