class Product {
  final int? id;
  final String name;
  final String brand;
  final String barcode;
  final String size;
  final String color;
  final double purchasePrice;
  final double sellingPrice;
  final int stock;

  Product({
    this.id,
    required this.name,
    required this.brand,
    required this.barcode,
    required this.size,
    required this.color,
    required this.purchasePrice,
    required this.sellingPrice,
    required this.stock,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'barcode': barcode,
      'size': size,
      'color': color,
      'purchasePrice': purchasePrice,
      'sellingPrice': sellingPrice,
      'stock': stock,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      brand: map['brand'] ?? '',
      barcode: map['barcode'] ?? '',
      size: map['size'] ?? '',
      color: map['color'] ?? '',
      purchasePrice: (map['purchasePrice'] ?? 0).toDouble(),
      sellingPrice: (map['sellingPrice'] ?? 0).toDouble(),
      stock: map['stock'] ?? 0,
    );
  }
}
