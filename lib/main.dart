import 'dart:async';

class Item {
  final String nome;
  final double preco;

  Item(this.nome, this.preco);
}

class GerenciadorCarrinho {
  final List<Item> _itens = [];
  double _descontoPercentual = 0.0;

  List<Item> get itens => _itens;

  void adicionarItem(Item item) {
    _itens.add(item);
  }

  Future<void> aplicarCupom(String cupom) async {
    // Simula validação remota do cupom
    await Future.delayed(Duration(milliseconds: 300));

    if (cupom == 'DESC10') {
      _descontoPercentual = 0.10;
    } else if (cupom == 'DESC50') {
      _descontoPercentual = 0.50;
    } else {
      throw Exception('Cupom inválido');
    }
  }

  Future<double> calcularTotalAsync() async {
    double total = 0.0;

    // Processa o cálculo de cada item assincronamente
    _itens.forEach((item) async {
      await Future.delayed(Duration(milliseconds: 50));
      total += item.preco;
    });

    return total * (1 - _descontoPercentual);
  }
}

void main() async {
  var carrinho = GerenciadorCarrinho();

  carrinho.adicionarItem(Item('Teclado', 150.0));
  carrinho.adicionarItem(Item('Mouse', 80.0));

  print('Aplicando cupom e calculando...');

  // Tenta aplicar um cupom inválido e calcular
  carrinho.aplicarCupom('CUPOM_EXPIRED');

  var total = await carrinho.calcularTotalAsync();
  
  print('Total a pagar: R\$ ${total.toStringAsFixed(2)}');
}
