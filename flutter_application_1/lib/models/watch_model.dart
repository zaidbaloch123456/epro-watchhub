class Watch {
  final String id;
  final String name;
  final String brand;
  final String type; // e.g., Analog, Digital, Automatic
  final double price;
  final String description;
  final List<String> imageUrls;
  final Map<String, dynamic> specifications;
  final int stock;
  final double rating;
  final int reviewCount;

  Watch({
    required this.id,
    required this.name,
    required this.brand,
    required this.type,
    required this.price,
    required this.description,
    required this.imageUrls,
    required this.specifications,
    required this.stock,
    this.rating = 0.0,
    this.reviewCount = 0,
  });

  factory Watch.fromJson(Map<String, dynamic> json) {
    return Watch(
      id: json['id'],
      name: json['name'],
      brand: json['brand'],
      type: json['type'],
      price: json['price'].toDouble(),
      description: json['description'],
      imageUrls: List<String>.from(json['imageUrls']),
      specifications: Map<String, dynamic>.from(json['specifications']),
      stock: json['stock'],
      rating: json['rating']?.toDouble() ?? 0.0,
      reviewCount: json['reviewCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'type': type,
      'price': price,
      'description': description,
      'imageUrls': imageUrls,
      'specifications': specifications,
      'stock': stock,
      'rating': rating,
      'reviewCount': reviewCount,
    };
  }

  Watch copyWith({
    String? id,
    String? name,
    String? brand,
    String? type,
    double? price,
    String? description,
    List<String>? imageUrls,
    Map<String, dynamic>? specifications,
    int? stock,
    double? rating,
    int? reviewCount,
  }) {
    return Watch(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      type: type ?? this.type,
      price: price ?? this.price,
      description: description ?? this.description,
      imageUrls: imageUrls ?? this.imageUrls,
      specifications: specifications ?? this.specifications,
      stock: stock ?? this.stock,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
    );
  }
}
