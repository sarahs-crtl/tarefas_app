# DoItDay

Aplicativo mobile feito em Flutter para organizar tarefas por dia, com cadastro/login, calendário e lista de tarefas.

## Descrição

O DoItDay permite que o usuário crie uma conta, entre no app e escolha um dia no calendário para gerenciar suas tarefas.

**Funcionalidades**

- Cadastro e login com validação de campos (nome, e-mail e senha com no mínimo 6 caracteres)
- Calendário mensal com troca de mês, destaque do dia atual e indicação dos dias que têm tarefas
- Adição de tarefas por dia, por meio de um `showDialog`
- Remoção de tarefas, arrastando o item para a esquerda ou tocando na lixeira
- Marcação de tarefas como concluídas (toda tarefa nova começa como pendente)
- Ordenação automática: pendentes primeiro e concluídas depois, ambas em ordem alfabética
- Barra de progresso com a quantidade de tarefas concluídas no dia

> Os dados (usuários e tarefas) ficam apenas na memória do app, sem Firebase ou banco de dados. Ao reiniciar o aplicativo, as informações são perdidas.

## Tecnologias utilizadas

- [Flutter](https://flutter.dev/) e [Dart](https://dart.dev/)
- Material Design 3
- `ChangeNotifier` e `ListenableBuilder` para gerenciamento de estado
- `Form`, `TextFormField` e validadores para os formulários
- `Dismissible` para remover tarefas deslizando
- `GridView` para montar o calendário
- Android Studio (SDK e emulador) e VS Code como ambientes de desenvolvimento

Nenhum pacote externo foi utilizado.

## Estrutura do projeto

```
lib/
├── main.dart                      # Ponto de entrada e tema do app
├── theme.dart                     # Cores, fundo em degradê e funções de data
├── models/
│   └── tarefa.dart                # Classe Tarefa
├── services/
│   └── app_state.dart             # Estado global: usuários e tarefas
├── screens/
│   ├── auth_screen.dart           # Login e cadastro
│   ├── calendar_screen.dart       # Tela do calendário
│   └── tasks_screen.dart          # Lista e adição de tarefas
└── widgets/
    └── calendario_custom.dart     # Calendário feito do zero
prints/
├── calendario.jpg                 # Print da tela do calendário
├── login.jpg                      # Print da tela de login
├── tarefa.jpg                     # Print da tela de tarefa
```

## Prints do projeto

| Login / Cadastro | Calendário | Lista de tarefas |
|:---:|:---:|:---:|
| ![Login](prints/login.jpg) | ![Calendário](prints/calendario.jpg) | ![Tarefas](prints/tarefa.jpg) |

## Instruções para rodar

### Pré-requisitos

- [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado e no PATH
- Android Studio com o Android SDK configurado
- Um emulador Android ou um celular com a depuração USB (ou sem fio) ativada

Rode `flutter doctor` e confira se o Flutter e o Android toolchain aparecem sem erros.

### Passo a passo

1. Crie um projeto Flutter:
   ```bash
   flutter create tarefas_app
   cd tarefas_app
   ```
2. Apague o `lib/main.dart` de exemplo e o arquivo `test/widget_test.dart`.
3. Copie a pasta `lib/` deste repositório para dentro do projeto, substituindo a existente.
4. Baixe as dependências:
   ```bash
   flutter pub get
   ```
5. Inicie o emulador (ou conecte o celular) e confira se ele aparece em:
   ```bash
   flutter devices
   ```
6. Execute o app:
   ```bash
   flutter run
   ```

### Como usar

1. Na primeira tela, toque em **Cadastrar**, preencha os dados e crie sua conta.
2. No calendário, escolha um dia e toque em **Selecionar o dia**.
3. Toque em **Adicionar tarefa** para criar uma tarefa.
4. Toque em uma tarefa para marcá-la como concluída (ou para desmarcá-la).
5. Arraste a tarefa para a esquerda, ou toque na lixeira, para removê-la.

## Autor

SARAH SILVA ALVES, 1203634-1
