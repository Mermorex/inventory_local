class Item {
  String id;
  String name;
  int quantity;
  String category;
  double price;
  String? description;
  DateTime createdAt;
  DateTime updatedAt;
  int minStock; // Low stock alert level

  Item({
    required this.id,
    required this.name,
    required this.quantity,
    required this.category,
    required this.price,
    this.description,
    required this.createdAt,
    required this.updatedAt,
    this.minStock = 5,
  });

  bool get isLowStock => quantity <= minStock;

  double get totalValue => quantity * price;
}
