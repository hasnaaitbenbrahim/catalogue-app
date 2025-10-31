import 'package:flutter/material.dart';
import '../models/product.dart';

class CartPage extends StatelessWidget {
  final List<Product> cart;
  final void Function(Product) onRemove;

  const CartPage({Key? key, required this.cart, required this.onRemove}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panier'),
      ),
      body: cart.isEmpty
          ? const Center(child: Text('Votre panier est vide'))
          : ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                final product = cart[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: CircleAvatar(child: Text(product.name.isNotEmpty ? product.name[0] : '?')),
                    title: Text(product.name),
                    subtitle: Text('${product.price} MAD'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () {
                        onRemove(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Produit supprimé du panier')),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}


