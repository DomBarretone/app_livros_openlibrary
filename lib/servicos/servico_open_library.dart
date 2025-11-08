import 'dart:convert';
import 'package:http/http.dart' as http;
import '../modelos/livro.dart';

class ServicoOpenLibrary {
  static const String _urlBase = 'https://openlibrary.org/search.json';

  Future<List<Livro>> buscarLivros(String termoBusca) async {
    final uri = Uri.parse('$_urlBase?q=${Uri.encodeQueryComponent(termoBusca)}');

    try {
      final resposta = await http.get(uri);

      if (resposta.statusCode == 200) {
        final dados = jsonDecode(resposta.body) as Map<String, dynamic>;
        final List<dynamic> docs = dados['docs'] ?? [];

        final livros = docs.map((doc) {
          return Livro.aPartirDoJson(doc as Map<String, dynamic>);
        }).toList();

        return livros;
      } else {
        throw Exception(
          'Erro ao buscar livros. Código HTTP: ${resposta.statusCode}',
        );
      }
    } catch (erro) {
      throw Exception('Falha ao conectar à API: $erro');
    }
  }
}
