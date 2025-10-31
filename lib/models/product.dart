class Product {
  final String name;
  final double price;
  final String description;
  bool isFavorite;

  Product({
    required this.name,
    required this.price,
    required this.description,
    this.isFavorite = false,
  });
}


