class OnlineProduct {
  final String name;
  final String? brand;
  final String? imageUrl;
  final String? quantity;
  final String? categories;

  OnlineProduct({
    required this.name,
    this.brand,
    this.imageUrl,
    this.quantity,
    this.categories,
  });

  factory OnlineProduct.fromJson(Map<String, dynamic> json) {
    return OnlineProduct(
      name: readString(json['product_name']) ?? '',
      brand: readString(json['brands']),
      imageUrl: readString(json['image_front_url']),
      quantity: readString(json['quantity']),
      categories: readString(json['categories']),
    );
  }

  static String? readString(dynamic value) {
    if (value is! String) {
      return null;
    }

    final trimmedValue = value.trim();

    return trimmedValue.isEmpty ? null : trimmedValue;
  }
}
