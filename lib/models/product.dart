class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String? category;
  final double? rating;
  final int stock;
  final bool isAvailable;
  final DateTime? createdAt;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.category,
    this.rating,
    this.stock = 0,
    this.isAvailable = true,
    this.createdAt,
  });

  /// Factory constructor to create a Product from a Map / JSON
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id']?.toString() ?? '',
      name: map['name']?.toString() ?? map['title']?.toString() ?? '',
      description: map['description']?.toString() ?? '',
      price: (map['price'] is num)
          ? (map['price'] as num).toDouble()
          : double.tryParse(map['price']?.toString() ?? '0.0') ?? 0.0,
      imageUrl: map['imageUrl']?.toString() ??
          map['image_url']?.toString() ??
          map['image']?.toString() ??
          '',
      category: map['category']?.toString(),
      rating: map['rating'] != null
          ? (map['rating'] is num
              ? (map['rating'] as num).toDouble()
              : double.tryParse(map['rating'].toString()))
          : null,
      stock: (map['stock'] is int)
          ? map['stock'] as int
          : int.tryParse(map['stock']?.toString() ?? '0') ?? 0,
      isAvailable: map['isAvailable'] ?? map['is_available'] ?? true,
      createdAt: map['createdAt'] != null
          ? DateTime.tryParse(map['createdAt'].toString())
          : (map['created_at'] != null
              ? DateTime.tryParse(map['created_at'].toString())
              : null),
    );
  }

  factory Product.fromJson(Map<String, dynamic> json) => Product.fromMap(json);

  /// Converts this Product instance to a Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'category': category,
      'rating': rating,
      'stock': stock,
      'isAvailable': isAvailable,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  Map<String, dynamic> toJson() => toMap();

  /// Creates a copy of this Product with updated fields
  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? imageUrl,
    String? category,
    double? rating,
    int? stock,
    bool? isAvailable,
    DateTime? createdAt,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      stock: stock ?? this.stock,
      isAvailable: isAvailable ?? this.isAvailable,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: $price, stock: $stock, isAvailable: $isAvailable)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Product &&
        other.id == id &&
        other.name == name &&
        other.description == description &&
        other.price == price &&
        other.imageUrl == imageUrl &&
        other.category == category &&
        other.rating == rating &&
        other.stock == stock &&
        other.isAvailable == isAvailable &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      name,
      description,
      price,
      imageUrl,
      category,
      rating,
      stock,
      isAvailable,
      createdAt,
    );
  }
}
