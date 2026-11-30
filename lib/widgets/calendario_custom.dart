import 'package:flutter/material.dart';
import '../theme.dart';

class CalendarioCustom extends StatefulWidget {
  final DateTime selecionado;
  final ValueChanged<DateTime> aoSelecionar;
  final bool Function(DateTime) temTarefas;

  const CalendarioCustom({
    super.key,
    required this.selecionado,
    required this.aoSelecionar,
    required this.temTarefas,
  });

  @override
  State<CalendarioCustom> createState() => _CalendarioCustomState();
}

class _CalendarioCustomState extends State<CalendarioCustom> {
  late DateTime _mes; // sempre dia 1 do mês exibido

  @override
  void initState() {
    super.initState();
    _mes = DateTime(widget.selecionado.year, widget.selecionado.month);
  }

  void _mudarMes(int delta) =>
      setState(() => _mes = DateTime(_mes.year, _mes.month + delta));

  @override
  Widget build(BuildContext context) {
    final hoje = soData(DateTime.now());
    final diasNoMes = DateTime(_mes.year, _mes.month + 1, 0).day;
    final vazios = _mes.weekday % 7; // domingo = 0
    final totalCelulas = vazios + diasNoMes;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Cores.cartao,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white12),
        boxShadow: [
          BoxShadow(
              color: Cores.roxo.withOpacity(0.5),
              blurRadius: 30,
              offset: const Offset(0, 10)),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton.filledTonal(
                onPressed: () => _mudarMes(-1),
                icon: const Icon(Icons.chevron_left_rounded),
              ),
              Text(
                '${nomeMes(_mes.month)} ${_mes.year}',
                style: const TextStyle(
                    fontSize: 19, fontWeight: FontWeight.w800),
              ),
              IconButton.filledTonal(
                onPressed: () => _mudarMes(1),
                icon: const Icon(Icons.chevron_right_rounded),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: ['D', 'S', 'T', 'Q', 'Q', 'S', 'S']
                .map((d) => Expanded(
                      child: Center(
                        child: Text(d,
                            style: const TextStyle(
                                color: Cores.ciano,
                                fontWeight: FontWeight.w900)),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 6),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: totalCelulas,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
            ),
            itemBuilder: (_, i) {
              if (i < vazios) return const SizedBox();
              final dia = DateTime(_mes.year, _mes.month, i - vazios + 1);
              final selecionado = dia == soData(widget.selecionado);
              final ehHoje = dia == hoje;
              final tem = widget.temTarefas(dia);

              return GestureDetector(
                onTap: () => widget.aoSelecionar(dia),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    gradient: selecionado ? gradientePrincipal : null,
                    shape: BoxShape.circle,
                    border: ehHoje && !selecionado
                        ? Border.all(color: Cores.ciano, width: 2)
                        : null,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '${dia.day}',
                        style: TextStyle(
                          fontWeight: selecionado || ehHoje
                              ? FontWeight.w900
                              : FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: tem ? Cores.lima : Colors.transparent,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
