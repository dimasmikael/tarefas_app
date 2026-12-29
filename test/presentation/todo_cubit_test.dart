import 'package:flutter_test/flutter_test.dart';
import 'package:tarefas_app/presentation/cubit/todo_cubit.dart';
import 'package:tarefas_app/presentation/cubit/todo_state.dart';

import '../helpers/fake_todo_repository.dart';

void main() {
  late FakeTodoRepository repository;
  late TodoCubit cubit;

  setUp(() {
    repository = FakeTodoRepository();
    cubit = TodoCubit(repository);
  });

  tearDown(() => cubit.close());

  TodoLoaded loaded() => cubit.state as TodoLoaded;

  test('começa carregando', () {
    expect(cubit.state, isA<TodoLoading>());
  });

  test('adiciona a tarefa sem espaços nas pontas', () async {
    await cubit.addTodo('  Estudar Dart  ');

    expect(loaded().todos.single.text, 'Estudar Dart');
    expect(loaded().pendingCount, 1);
  });

  test('ignora texto vazio', () async {
    await cubit.addTodo('   ');

    expect(repository.todos, isEmpty);
  });

  test('conclui e exclui uma tarefa', () async {
    await cubit.addTodo('Estudar Dart');

    await cubit.toggleCompletion(loaded().todos.single);
    expect(loaded().pendingCount, 0);

    await cubit.deleteTodo(loaded().todos.single);
    expect(loaded().todos, isEmpty);
  });

  test('emite falha quando o repositório lança erro', () async {
    repository.shouldFail = true;

    await cubit.loadTodos();

    expect(cubit.state, isA<TodoFailure>());
  });
}
