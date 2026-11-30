import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../theme.dart';
import 'calendar_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _form = GlobalKey<FormState>();
  final _nome = TextEditingController();
  final _email = TextEditingController();
  final _senha = TextEditingController();
  bool _cadastro = false;
  bool _ocultar = true;

  @override
  void dispose() {
    _nome.dispose();
    _email.dispose();
    _senha.dispose();
    super.dispose();
  }

  void _enviar() {
    if (!_form.currentState!.validate()) return;

    final erro = _cadastro
        ? appState.cadastrar(_nome.text, _email.text, _senha.text)
        : appState.entrar(_email.text, _senha.text);

    if (erro != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(erro),
          backgroundColor: Cores.magenta,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const CalendarScreen()),
    );
  }

  InputDecoration _decoracao(String rotulo, IconData icone, {Widget? sufixo}) {
    OutlineInputBorder borda(Color cor) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: cor, width: 1.5),
        );
    return InputDecoration(
      labelText: rotulo,
      prefixIcon: Icon(icone, color: Cores.ciano),
      suffixIcon: sufixo,
      filled: true,
      fillColor: Colors.white.withOpacity(0.08),
      labelStyle: const TextStyle(color: Colors.white70),
      enabledBorder: borda(Colors.white24),
      focusedBorder: borda(Cores.ciano),
      errorBorder: borda(Cores.amarelo),
      focusedErrorBorder: borda(Cores.amarelo),
      errorStyle: const TextStyle(color: Cores.amarelo),
    );
  }

  Widget _aba(String texto, bool ativa, VoidCallback aoTocar) {
    return Expanded(
      child: GestureDetector(
        onTap: aoTocar,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            gradient: ativa ? gradientePrincipal : null,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            texto,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: ativa ? Colors.white : Colors.white60,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FundoGradiente(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _form,
                child: Column(
                  children: [
                    // Logo
                    Transform.rotate(
                      angle: -0.12,
                      child: Container(
                        width: 92,
                        height: 92,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Cores.lima, Cores.ciano],
                          ),
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: Cores.ciano.withOpacity(0.5),
                              blurRadius: 30,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.checklist_rounded,
                            size: 54, color: Cores.fundo),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'DoItDay',
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                    const Text('Um dia de cada vez. Uma tarefa de cada vez.',
                        style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 28),

                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Cores.cartao.withOpacity(0.85),
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.black26,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                _aba('Entrar', !_cadastro,
                                    () => setState(() => _cadastro = false)),
                                _aba('Cadastrar', _cadastro,
                                    () => setState(() => _cadastro = true)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          if (_cadastro) ...[
                            TextFormField(
                              controller: _nome,
                              textCapitalization: TextCapitalization.words,
                              decoration:
                                  _decoracao('Nome', Icons.person_rounded),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Informe seu nome'
                                  : null,
                            ),
                            const SizedBox(height: 14),
                          ],
                          TextFormField(
                            controller: _email,
                            keyboardType: TextInputType.emailAddress,
                            decoration:
                                _decoracao('Email', Icons.alternate_email),
                            validator: (v) {
                              final t = v?.trim() ?? '';
                              if (t.isEmpty) return 'Informe seu e-mail';
                              final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                  .hasMatch(t);
                              return ok ? null : 'E-mail inválido';
                            },
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _senha,
                            obscureText: _ocultar,
                            decoration: _decoracao(
                              'Senha',
                              Icons.lock_rounded,
                              sufixo: IconButton(
                                icon: Icon(
                                  _ocultar
                                      ? Icons.visibility_rounded
                                      : Icons.visibility_off_rounded,
                                  color: Colors.white54,
                                ),
                                onPressed: () =>
                                    setState(() => _ocultar = !_ocultar),
                              ),
                            ),
                            validator: (v) => (v == null || v.length < 6)
                                ? 'Mínimo de 6 caracteres'
                                : null,
                          ),
                          const SizedBox(height: 22),
                          SizedBox(
                            width: double.infinity,
                            height: 54,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: gradientePrincipal,
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Cores.magenta.withOpacity(0.45),
                                    blurRadius: 18,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: ElevatedButton(
                                onPressed: _enviar,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                ),
                                child: Text(
                                  _cadastro ? 'Criar conta' : 'Entrar',
                                  style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w800),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
