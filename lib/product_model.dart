class Product {
  String id;
  String name;
  String price;
  String category;
  int quantity; // Tambahkan ini

  Product({
    required this.id, 
    required this.name, 
    required this.price, 
    required this.category,
    this.quantity = 0, // Default 0
  });
}