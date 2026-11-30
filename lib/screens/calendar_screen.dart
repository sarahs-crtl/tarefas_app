import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../theme.dart';
import '../widgets/calendario_custom.dart';
import 'auth_screen.dart';
import 'tasks_screen.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _selecionado = soData(DateTime.now());

  void _sair() {
    appState.sair();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const AuthScreen()),
    );
  }

  void _abrirDia() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => TasksScreen(dia: _selecionado)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FundoGradiente(
        child: SafeArea(
          child: ListenableBuilder(
            listenable: appState,
            builder: (context, _) {
              final pend = appState.pendentes(_selecionado);
              return SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Bem-vindo(a),\n${appState.nomeUsuario}!',
                            style: const TextStyle(
                                fontSize: 30,
                                height: 1.15,
                                fontWeight: FontWeight.w900),
                          ),
                        ),
                        IconButton.filledTonal(
                          tooltip: 'Sair',
                          onPressed: _sair,
                          icon: const Icon(Icons.logout_rounded),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    CalendarioCustom(
                      selecionado: _selecionado,
                      aoSelecionar: (d) => setState(() => _selecionado = d),
                      temTarefas: appState.temTarefas,
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.event_available_rounded,
                              color: Cores.lima, size: 30),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${nomeDiaSemana(_selecionado)}, ${formatarData(_selecionado)}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w800),
                                ),
                                Text(
                                  pend == 0
                                      ? 'Nenhuma tarefa pendente'
                                      : '$pend tarefa(s) pendente(s)',
                                  style: const TextStyle(
                                      color: Colors.white70),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 58,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                              colors: [Cores.lima, Cores.ciano]),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ElevatedButton.icon(
                          onPressed: _abrirDia,
                          icon: const Icon(Icons.arrow_forward_rounded),
                          label: const Text('Selecionar o dia',
                              style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w900)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            foregroundColor: Cores.fundo,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
