import 'package:flutter/material.dart';
import 'details_page.dart';

class Product {
  final String name;
  final double price;
  final String description;
  
  Product(this.name, this.price, this.description);
}

class HomePage extends StatelessWidget {
  final List<Product> products = [
    Product('Ordinateur', 3500.0, 'Ordinateur portable 16Go RAM'),
    Product('Smartphone', 1200.0, 'Smartphone dernière génération'),
    Product('Casque audio', 250.0, 'Casque sans fil Bluetooth'),
    Product('Montre connectée', 450.0, 'Montre connectée avec suivi santé'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Catalogue de produits'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            elevation: 2,
            child: ListTile(
              title: Text(
                product.name,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                '${product.price} MAD',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.green[700],
                ),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey[600],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailsPage(product: product),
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
