import 'package:flutter/material.dart';
import '../modelos/livro.dart';
import '../servicos/servico_open_library.dart';

class PesquisaLivrosControle extends ChangeNotifier {
  final ServicoOpenLibrary _servico;

  PesquisaLivrosControle(this._servico);

  List<Livro> _livros = [];
  bool _carregando = false;
  String? _mensagemErro;
  String _ultimoTermo = '';

  List<Livro> get livros => _livros;
  bool get carregando => _carregando;
  String? get mensagemErro => _mensagemErro;
  String get ultimoTermo => _ultimoTermo;

  Future<void> buscar(String termo) async {
    final termoTratado = termo.trim();
    if (termoTratado.isEmpty) {
      limpar();
      return;
    }

    _carregando = true;
    _mensagemErro = null;
    _ultimoTermo = termoTratado;
    notifyListeners();

    try {
      final resultados = await _servico.buscarLivros(termoTratado);
      _livros = resultados;
    } catch (erro) {
      _mensagemErro = erro.toString();
      _livros = [];
    } finally {
      _carregando = false;
      notifyListeners();
    }
  }

  void limpar() {
    _livros = [];
    _mensagemErro = null;
    _ultimoTermo = '';
    notifyListeners();
  }
}
