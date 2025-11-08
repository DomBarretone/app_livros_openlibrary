import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controle/pesquisa_livros_controle.dart';
import 'servicos/servico_open_library.dart';
import 'widgets/item_livro_lista.dart';

void main() {
  runApp(const AplicativoLivros());
}

class AplicativoLivros extends StatelessWidget {
  const AplicativoLivros({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PesquisaLivrosControle(ServicoOpenLibrary()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Pesquisa de Livros com OpenLibrary',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const TelaInicial(),
      ),
    );
  }
}

class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialEstado();
}

class _TelaInicialEstado extends State<TelaInicial> {
  final TextEditingController _controladorBusca = TextEditingController();

  @override
  void dispose() {
    _controladorBusca.dispose();
    super.dispose();
  }

  void _aoBuscar() {
    final controle = context.read<PesquisaLivrosControle>();
    controle.buscar(_controladorBusca.text);
    FocusScope.of(context).unfocus(); // fecha o teclado
  }

  void _aoLimpar() {
    final controle = context.read<PesquisaLivrosControle>();
    _controladorBusca.clear();
    controle.limpar();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final controle = context.watch<PesquisaLivrosControle>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pesquisa de Livros com OpenLibrary'),
      ),
      body: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.only(left: 12, right: 12, top: 12, bottom: 4),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controladorBusca,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => _aoBuscar(),
                    decoration: const InputDecoration(
                      labelText: 'Digite título, autor ou termo',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  tooltip: 'Buscar',
                  onPressed: _aoBuscar,
                  icon: const Icon(Icons.search),
                ),
                IconButton(
                  tooltip: 'Limpar busca',
                  onPressed: _aoLimpar,
                  icon: const Icon(Icons.clear),
                ),
              ],
            ),
          ),
          _construirEstadoCarregando(controle),
          Expanded(
            child: _construirResultados(controle),
          ),
        ],
      ),
    );
  }

  Widget _construirEstadoCarregando(PesquisaLivrosControle controle) {
    if (controle.carregando) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 8.0),
        child: LinearProgressIndicator(),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _construirResultados(PesquisaLivrosControle controle) {
    if (controle.carregando) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (controle.mensagemErro != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            controle.mensagemErro!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.red),
          ),
        ),
      );
    }

    if (controle.livros.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            controle.ultimoTermo.isEmpty
                ? 'Digite um termo de busca e toque no botão de lupa.'
                : 'Nenhum resultado encontrado para: "${controle.ultimoTermo}".',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: controle.livros.length,
      itemBuilder: (context, indice) {
        final livro = controle.livros[indice];
        return ItemLivroLista(livro: livro);
      },
    );
  }
}
