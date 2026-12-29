/// Tarefa do usuário. Imutável e sem dependência de Flutter ou banco de dados.
class Todo {
  const Todo({required this.id, required this.text, this.isCompleted = false});

  final int id;
  final String text;
  final bool isCompleted;

  Todo toggleCompletion() =>
      Todo(id: id, text: text, isCompleted: !isCompleted);

  @override
  bool operator ==(Object other) =>
      other is Todo &&
      other.id == id &&
      other.text == text &&
      other.isCompleted == isCompleted;

  @override
  int get hashCode => Object.hash(id, text, isCompleted);
}
