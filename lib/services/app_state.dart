import 'package:flutter/foundation.dart';
import '../models/tarefa.dart';
import '../theme.dart';

class AppState extends ChangeNotifier {

  final Map<String, String> _senhas = {};
  final Map<String, String> _nomes = {};


  final Map<String, Map<DateTime, List<Tarefa>>> _tarefas = {};

  String? _emailAtual;

  String get nomeUsuario => _nomes[_emailAtual] ?? '';

  String? cadastrar(String nome, String email, String senha) {
    final e = email.trim().toLowerCase();
    if (_senhas.containsKey(e)) return 'Este e-mail já está cadastrado.';
    _senhas[e] = senha;
    _nomes[e] = nome.trim();
    _emailAtual = e;
    notifyListeners();
    return null;
  }

  String? entrar(String email, String senha) {
    final e = email.trim().toLowerCase();
    if (!_senhas.containsKey(e)) return 'E-mail não cadastrado. Cadastre-se!';
    if (_senhas[e] != senha) return 'Senha incorreta.';
    _emailAtual = e;
    notifyListeners();
    return null;
  }

  void sair() {
    _emailAtual = null;
    notifyListeners();
  }

  Map<DateTime, List<Tarefa>> get _meusDias =>
      _tarefas.putIfAbsent(_emailAtual ?? '', () => {});

  String _normalizar(String s) {
    const com = 'áàâãäéèêëíìîïóòôõöúùûüçñ';
    const sem = 'aaaaaeeeeiiiiooooouuuucn';
    var r = s.toLowerCase();
    for (var i = 0; i < com.length; i++) {
      r = r.replaceAll(com[i], sem[i]);
    }
    return r;
  }

  List<Tarefa> tarefasDoDia(DateTime dia) {
    final lista = List<Tarefa>.from(_meusDias[soData(dia)] ?? []);
    lista.sort((a, b) {
      if (a.concluida != b.concluida) return a.concluida ? 1 : -1;
      return _normalizar(a.titulo).compareTo(_normalizar(b.titulo));
    });
    return lista;
  }

  bool temTarefas(DateTime dia) => (_meusDias[soData(dia)] ?? []).isNotEmpty;

  int pendentes(DateTime dia) =>
      (_meusDias[soData(dia)] ?? []).where((t) => !t.concluida).length;

  void adicionar(DateTime dia, String titulo) {
    _meusDias.putIfAbsent(soData(dia), () => []).add(
          Tarefa(
            id: DateTime.now().microsecondsSinceEpoch.toString(),
            titulo: titulo.trim(),
          ),
        );
    notifyListeners();
  }

  void remover(DateTime dia, String id) {
    _meusDias[soData(dia)]?.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  void alternarConclusao(DateTime dia, String id) {
    final lista = _meusDias[soData(dia)] ?? [];
    for (final t in lista) {
      if (t.id == id) t.concluida = !t.concluida;
    }
    notifyListeners();
  }
}

final appState = AppState();
