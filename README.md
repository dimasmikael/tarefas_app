# Tarefas

[![CI](https://github.com/dimasmikael/tarefas_app/actions/workflows/ci.yml/badge.svg)](https://github.com/dimasmikael/tarefas_app/actions/workflows/ci.yml)

App de lista de tarefas para Android e iOS, feito em Flutter. O escopo é pequeno de
propósito: o foco é mostrar separação de camadas, gerência de estado previsível,
persistência local e testes automatizados.

<p>
  <img src="docs/screenshots/vazio.png" width="240" alt="Tela sem tarefas">
  <img src="docs/screenshots/nova-tarefa.png" width="240" alt="Diálogo de nova tarefa">
  <img src="docs/screenshots/lista.png" width="240" alt="Lista com uma tarefa concluída">
</p>

## Funcionalidades

- Criar, concluir e excluir tarefas
- Contador de pendências
- Dados salvos no aparelho, sem necessidade de internet
- Tema claro e escuro conforme o sistema
- Estados de carregamento, lista vazia e erro com nova tentativa

## Tecnologias

| Item | Uso |
|---|---|
| Flutter 3.47 / Dart 3.13 | Interface e linguagem |
| flutter_bloc (Cubit) | Gerência de estado |
| Isar Community | Banco de dados local |
| GitHub Actions | Formatação, análise e testes a cada push |

## Arquitetura

O projeto segue os princípios da Clean Architecture: as dependências apontam para
o domínio, que não conhece Flutter nem banco de dados.

```
lib/
├── domain/          # regras de negócio em Dart puro
│   ├── entities/        Todo
│   └── repositories/    contrato TodoRepository
├── data/            # implementação da persistência
│   ├── models/          TodoIsar (mapeamento banco <-> domínio)
│   └── repositories/    IsarTodoRepository
├── presentation/    # interface
│   ├── cubit/           TodoCubit e TodoState
│   ├── pages/           TodoPage e TodoView
│   └── widgets/         TodoTile e AddTodoDialog
├── app.dart         # MaterialApp e tema
└── main.dart        # composição das dependências
```

```mermaid
flowchart LR
  UI[presentation] --> D[domain]
  DATA[data] --> D
  MAIN[main.dart] --> UI
  MAIN --> DATA
```

### Decisões de projeto

- **Repositório como contrato.** A interface fica no domínio e a implementação em
  `data`. Trocar o banco não altera a tela nem o Cubit.
- **Modelo separado da entidade.** As anotações do Isar ficam em `TodoIsar`, e
  `Todo` continua sendo uma classe Dart simples.
- **Estados com `sealed class`.** O `switch` da tela precisa tratar todos os casos,
  e o compilador acusa se faltar algum.
- **Sem camada de use cases.** Hoje cada caso de uso apenas repassaria a chamada ao
  repositório. A camada passa a valer a pena quando houver regra de negócio.

## Como rodar

Requer o Flutter 3.47 ou superior.

```bash
git clone https://github.com/dimasmikael/tarefas_app.git
cd tarefas_app
flutter pub get
flutter run
```

Depois de alterar o modelo do banco, gere o código novamente:

```bash
dart run build_runner build
```

## Testes

```bash
flutter analyze
flutter test
```

| Teste | O que cobre |
|---|---|
| `test/domain` | Regra de conclusão da entidade |
| `test/presentation/todo_cubit_test.dart` | Estados do Cubit, validação e falha do repositório |
| `test/presentation/todo_page_test.dart` | Fluxo de adicionar, concluir e excluir na tela |

Os testes usam um repositório em memória, o que dispensa banco e emulador.

## Plataformas testadas

- Android 10 (API 29) e Android 16 (API 36), em emulador
- iOS: o projeto está configurado, mas ainda não foi compilado nem testado

## Próximos passos

- Editar o texto de uma tarefa
- Filtrar entre pendentes e concluídas
- Testes de integração do repositório Isar
