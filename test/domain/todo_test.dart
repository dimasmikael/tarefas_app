import 'package:flutter_test/flutter_test.dart';
import 'package:tarefas_app/domain/entities/todo.dart';

void main() {
  test('toggleCompletion inverte o status e mantém os demais campos', () {
    const todo = Todo(id: 1, text: 'Estudar Dart');

    final done = todo.toggleCompletion();

    expect(done, const Todo(id: 1, text: 'Estudar Dart', isCompleted: true));
    expect(done.toggleCompletion(), todo);
  });
}
