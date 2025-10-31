import 'package:flutter/material.dart';
import '../models/product.dart';

class FavoritesPage extends StatelessWidget {
  final List<Product> favorites;

  const FavoritesPage({Key? key, required this.favorites}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favoris'),
      ),
      body: favorites.isEmpty
          ? const Center(child: Text('Aucun favori pour le moment'))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final product = favorites[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: CircleAvatar(child: Text(product.name.isNotEmpty ? product.name[0] : '?')),
                    title: Text(product.name),
                    subtitle: Text('${product.price} MAD'),
                  ),
                );
              },
            ),
    );
  }
}


