import 'package:flutter/material.dart';
import 'details_page.dart';
import 'models/product.dart';
import 'pages/add_product_page.dart';
import 'pages/cart_page.dart';
import 'pages/favorites_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Product> _products = [
    Product(name: 'Ordinateur', price: 3500.0, description: 'Ordinateur portable 16Go RAM'),
    Product(name: 'Smartphone', price: 1200.0, description: 'Smartphone dernière génération'),
    Product(name: 'Casque audio', price: 250.0, description: 'Casque sans fil Bluetooth'),
    Product(name: 'Montre connectée', price: 450.0, description: 'Montre connectée avec suivi santé'),
  ];
  List<Product> _cart = [];
  List<Product> _favorites = [];
  bool _sortAscending = true;

  void _addToCart(Product product) {
    setState(() {
      _cart.add(product);
    });
  }

  void _toggleFavorite(Product product) {
    setState(() {
      product.isFavorite = !product.isFavorite;
      if (product.isFavorite) {
        _favorites.add(product);
      } else {
        _favorites.remove(product);
      }
    });
  }

  void _addProduct(Product product) {
    setState(() {
      _products.add(product);
      _applySort();
    });
  }

  void _applySort() {
    _products.sort((a, b) => _sortAscending ? a.price.compareTo(b.price) : b.price.compareTo(a.price));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalogue de produits'),
        actions: [
          Row(
            children: [
              IconButton(
                tooltip: _sortAscending ? 'Trier prix décroissant' : 'Trier prix croissant',
                icon: Icon(_sortAscending ? Icons.sort : Icons.sort_by_alpha),
                onPressed: () {
                  setState(() {
                    _sortAscending = !_sortAscending;
                    _applySort();
                  });
                },
              ),
              Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CartPage(
                            cart: _cart,
                            onRemove: (p) {
                              setState(() {
                                _cart.remove(p);
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
                  if (_cart.isNotEmpty)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.redAccent,
                        child: Text(
                          _cart.length.toString(),
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.favorite),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FavoritesPage(favorites: _favorites),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final newProduct = await Navigator.push<Product?>(
            context,
            MaterialPageRoute(builder: (_) => const AddProductPage()),
          );
          if (newProduct != null) {
            _addProduct(newProduct);
          }
        },
      ),
      body: ListView.builder(
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final product = _products[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: CircleAvatar(child: Text(product.name.isNotEmpty ? product.name[0] : '?')),
              title: Text(product.name),
              subtitle: Text('${product.price} MAD'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(
                      product.isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: Colors.pink,
                    ),
                    onPressed: () => _toggleFavorite(product),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    tooltip: 'Supprimer',
                    onPressed: () {
                      setState(() {
                        _favorites.remove(product);
                        _cart.remove(product);
                        _products.remove(product);
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Produit supprimé')),
                      );
                    },
                  ),
                ],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailsPage(
                      product: product,
                      onAdd: (p) => _addToCart(p),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
