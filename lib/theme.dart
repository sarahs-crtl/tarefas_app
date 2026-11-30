import 'package:flutter/material.dart';

class Cores {
  static const fundo = Color(0xFF14062E);
  static const cartao = Color(0xFF2A1260);
  static const roxo = Color(0xFF7B2FFF);
  static const magenta = Color(0xFFFF2E93);
  static const ciano = Color(0xFF00E5FF);
  static const lima = Color(0xFFB6FF3B);
  static const amarelo = Color(0xFFFFD60A);
}

const gradientePrincipal = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Cores.magenta, Cores.roxo],
);

class FundoGradiente extends StatelessWidget {
  final Widget child;
  const FundoGradiente({super.key, required this.child});

  Widget _bolha(double tamanho, Color cor) => Container(
        width: tamanho,
        height: tamanho,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [cor.withOpacity(0.55), cor.withOpacity(0.0)],
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF2B0F63), Cores.fundo],
        ),
      ),
      child: Stack(
        children: [
          Positioned(top: -80, right: -60, child: _bolha(260, Cores.magenta)),
          Positioned(bottom: -100, left: -80, child: _bolha(300, Cores.ciano)),
          Positioned(top: 300, left: -90, child: _bolha(180, Cores.roxo)),
          child,
        ],
      ),
    );
  }
}

const _meses = [
  'Janeiro', 'Fevereiro', 'Março', 'Abril', 'Maio', 'Junho',
  'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro'
];
const _dias = [
  'Segunda-feira', 'Terça-feira', 'Quarta-feira', 'Quinta-feira',
  'Sexta-feira', 'Sábado', 'Domingo'
];

String nomeMes(int mes) => _meses[mes - 1];
String nomeDiaSemana(DateTime d) => _dias[d.weekday - 1];

String formatarData(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

DateTime soData(DateTime d) => DateTime(d.year, d.month, d.day);
