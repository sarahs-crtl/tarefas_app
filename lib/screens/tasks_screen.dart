import 'package:flutter/material.dart';
import '../models/tarefa.dart';
import '../services/app_state.dart';
import '../theme.dart';

class TasksScreen extends StatelessWidget {
  final DateTime dia;
  const TasksScreen({super.key, required this.dia});

  Future<void> _novaTarefa(BuildContext context) async {
    final titulo = await showDialog<String>(
      context: context,
      builder: (_) => const _DialogoNovaTarefa(),
    );
    if (titulo != null) appState.adicionar(dia, titulo);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Container(
        decoration: BoxDecoration(
          gradient: gradientePrincipal,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: Cores.magenta.withOpacity(0.5), blurRadius: 20),
          ],
        ),
        child: FloatingActionButton.extended(
          onPressed: () => _novaTarefa(context),
          backgroundColor: Colors.transparent,
          elevation: 0,
          focusElevation: 0,
          hoverElevation: 0,
          highlightElevation: 0,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add_rounded, size: 28),
          label: const Text('Adicionar tarefa',
              style: TextStyle(fontWeight: FontWeight.w800)),
        ),
      ),
      body: FundoGradiente(
        child: SafeArea(
          child: ListenableBuilder(
            listenable: appState,
            builder: (context, _) {
              final todas = appState.tarefasDoDia(dia);
              final pendentes = todas.where((t) => !t.concluida).toList();
              final concluidas = todas.where((t) => t.concluida).toList();
              final progresso =
                  todas.isEmpty ? 0.0 : concluidas.length / todas.length;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 8, 20, 0),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.arrow_back_rounded),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Dia ${formatarData(dia)}',
                                  style: const TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.w900)),
                              Text(nomeDiaSemana(dia),
                                  style: const TextStyle(
                                      color: Cores.ciano,
                                      fontWeight: FontWeight.w700)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${concluidas.length} de ${todas.length} concluídas',
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: progresso,
                            minHeight: 10,
                            backgroundColor: Colors.white12,
                            valueColor: const AlwaysStoppedAnimation(
                                Cores.lima),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: todas.isEmpty
                        ? const _Vazio()
                        : ListView(
                            padding:
                                const EdgeInsets.fromLTRB(20, 8, 20, 110),
                            children: [
                              if (pendentes.isNotEmpty) ...[
                                _Titulo('EM ANDAMENTO (${pendentes.length})',
                                    Cores.ciano),
                                ...pendentes.map((t) => _ItemTarefa(
                                    dia: dia, tarefa: t)),
                              ],
                              if (concluidas.isNotEmpty) ...[
                                _Titulo('CONCLUÍDAS (${concluidas.length})',
                                    Cores.lima),
                                ...concluidas.map((t) => _ItemTarefa(
                                    dia: dia, tarefa: t)),
                              ],
                            ],
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Titulo extends StatelessWidget {
  final String texto;
  final Color cor;
  const _Titulo(this.texto, this.cor);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 14, 0, 8),
        child: Text(texto,
            style: TextStyle(
                color: cor, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
      );
}

class _Vazio extends StatelessWidget {
  const _Vazio();

  @override
  Widget build(BuildContext context) => const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.rocket_launch_rounded,
                size: 70, color: Cores.amarelo),
            SizedBox(height: 12),
            Text('Dia livre por enquanto!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            Text('Toque em "Adicionar tarefa" para começar.',
                style: TextStyle(color: Colors.white70)),
          ],
        ),
      );
}

class _ItemTarefa extends StatelessWidget {
  final DateTime dia;
  final Tarefa tarefa;
  const _ItemTarefa({required this.dia, required this.tarefa});

  @override
  Widget build(BuildContext context) {
    final feita = tarefa.concluida;
    final cor = feita ? Cores.lima : Cores.ciano;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Dismissible(
        key: ValueKey(tarefa.id),
        direction: DismissDirection.endToStart,
        onDismissed: (_) => appState.remover(dia, tarefa.id),
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 22),
          decoration: BoxDecoration(
            color: Cores.magenta,
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Icon(Icons.delete_rounded, size: 30),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Cores.cartao,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: cor.withOpacity(0.6), width: 1.5),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.fromLTRB(14, 4, 4, 4),
            onTap: () => appState.alternarConclusao(dia, tarefa.id),
            leading: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: feita ? Cores.lima : Colors.transparent,
                border: Border.all(color: cor, width: 3),
              ),
              child: feita
                  ? const Icon(Icons.check_rounded,
                      size: 20, color: Cores.fundo)
                  : null,
            ),
            title: Text(
              tarefa.titulo,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: feita ? Colors.white54 : Colors.white,
                decoration: feita ? TextDecoration.lineThrough : null,
              ),
            ),
            trailing: IconButton(
              tooltip: 'Remover',
              icon: const Icon(Icons.delete_outline_rounded,
                  color: Colors.white54),
              onPressed: () => appState.remover(dia, tarefa.id),
            ),
          ),
        ),
      ),
    );
  }
}

class _DialogoNovaTarefa extends StatefulWidget {
  const _DialogoNovaTarefa();

  @override
  State<_DialogoNovaTarefa> createState() => _DialogoNovaTarefaState();
}

class _DialogoNovaTarefaState extends State<_DialogoNovaTarefa> {
  final _controller = TextEditingController();
  String? _erro;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _confirmar() {
    final texto = _controller.text.trim();
    if (texto.isEmpty) {
      setState(() => _erro = 'Escreva o nome da tarefa');
      return;
    }
    Navigator.of(context).pop(texto);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Cores.cartao,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      title: const Text('Nova tarefa',
          style: TextStyle(fontWeight: FontWeight.w900)),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        onSubmitted: (_) => _confirmar(),
        decoration: InputDecoration(
          hintText: 'Ex.: Estudar Flutter',
          errorText: _erro,
          filled: true,
          fillColor: Colors.white.withOpacity(0.08),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _confirmar,
          style: FilledButton.styleFrom(backgroundColor: Cores.magenta),
          child: const Text('Adicionar'),
        ),
      ],
    );
  }
}
