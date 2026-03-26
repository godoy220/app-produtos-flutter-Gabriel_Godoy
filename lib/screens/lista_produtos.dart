import 'package:flutter/material.dart';
import '../models/produto.dart';
import 'cadastro_produto.dart';
import 'detalhe_produto.dart';

// Obrigatório ser StatefulWidget para atualizar a lista com setState
class ListaProdutosScreen extends StatefulWidget {
  const ListaProdutosScreen({super.key});

  @override
  State<ListaProdutosScreen> createState() => _ListaProdutosScreenState();
}

class _ListaProdutosScreenState extends State<ListaProdutosScreen> {
  // Lista para armazenar os produtos cadastrados
  List<Produto> produtos = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Produtos'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      // Exibe mensagem se a lista estiver vazia, ou a ListView se tiver itens
      body: produtos.isEmpty
          ? const Center(
              child: Text(
                'Nenhum produto cadastrado.\nClique no + para adicionar.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: produtos.length,
              itemBuilder: (context, index) {
                final produto = produtos[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.blueAccent,
                      child: Icon(Icons.inventory, color: Colors.white),
                    ),
                    title: Text(produto.nome, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('R\$ ${produto.preco.toStringAsFixed(2)}'),
                    onTap: () {
                      // Navega para a Tela 3 passando o produto selecionado
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetalheProdutoScreen(produto: produto),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      // Botão FAB (+) para ir para a Tela 2
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () async {
          // Usa o await para esperar o retorno da tela de cadastro
          final produtoRetornado = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CadastroProdutoScreen(),
            ),
          );

          // Se um produto foi retornado, adiciona à lista e atualiza a tela
          if (produtoRetornado != null) {
            setState(() {
              produtos.add(produtoRetornado);
            });
          }
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}