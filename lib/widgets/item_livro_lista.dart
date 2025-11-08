import 'package:flutter/material.dart';
import '../modelos/livro.dart';

class ItemLivroLista extends StatelessWidget {
  final Livro livro;

  const ItemLivroLista({super.key, required this.livro});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: ListTile(
        leading: _construirCapa(),
        title: Text(
          livro.titulo,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          livro.autores,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget _construirCapa() {
    final url = livro.urlCapa;

    if (url == null) {
      return const SizedBox(
        width: 50,
        height: 70,
        child: Icon(Icons.book, size: 32),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: Image.network(
        url,
        width: 50,
        height: 70,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) {
          return const SizedBox(
            width: 50,
            height: 70,
            child: Icon(Icons.broken_image),
          );
        },
      ),
    );
  }
}
