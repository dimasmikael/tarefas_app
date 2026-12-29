import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarefas_app/app.dart';

import '../helpers/fake_todo_repository.dart';

void main() {
  testWidgets('adiciona, conclui e exclui uma tarefa', (tester) async {
    await tester.pumpWidget(TodoApp(repository: FakeTodoRepository()));
    await tester.pumpAndSettle();
    expect(find.text('Nenhuma tarefa por aqui.'), findsOneWidget);

    await tester.tap(find.byTooltip('Nova tarefa'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Estudar Dart');
    await tester.tap(find.text('Adicionar'));
    await tester.pumpAndSettle();
    expect(find.text('1 tarefa pendente'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(find.text('Tudo concluído'), findsOneWidget);

    await tester.tap(find.byTooltip('Excluir tarefa'));
    await tester.pumpAndSettle();
    expect(find.text('Nenhuma tarefa por aqui.'), findsOneWidget);
  });
}
