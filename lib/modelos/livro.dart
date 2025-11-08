class Livro {
  final String titulo;
  final String autores;
  final int? idCapa;

  Livro({
    required this.titulo,
    required this.autores,
    required this.idCapa,
  });

  factory Livro.aPartirDoJson(Map<String, dynamic> json) {
    // título
    final titulo = json['title']?.toString() ?? 'Título desconhecido';

    // autores (lista -> string única)
    final List<dynamic>? listaAutores = json['author_name'] as List<dynamic>?;
    final autores = (listaAutores != null && listaAutores.isNotEmpty)
        ? listaAutores.join(', ')
        : 'Autor desconhecido';

    // cover_i
    final capa = json['cover_i'];
    int? idCapa;
    if (capa is int) {
      idCapa = capa;
    } else if (capa is String) {
      idCapa = int.tryParse(capa);
    }

    return Livro(
      titulo: titulo,
      autores: autores,
      idCapa: idCapa,
    );
  }

  /// Monta a URL da capa, se existir.
  String? get urlCapa {
    if (idCapa == null) return null;
    return 'https://covers.openlibrary.org/b/id/$idCapa-M.jpg';
  }
}
