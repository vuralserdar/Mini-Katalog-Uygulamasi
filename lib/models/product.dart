class Product {
  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.currency,
    required this.imageUrl,
    required this.specs,
  });

  final int id;
  final String name;
  final String tagline;
  final String description;
  final String price;
  final String currency;
  final String imageUrl;
  final Map<String, String> specs;

  factory Product.fromJson(Map<String, dynamic> json) {
    final rawSpecs = json['specs'];
    final parsedSpecs = <String, String>{};

    if (rawSpecs is Map) {
      for (final entry in rawSpecs.entries) {
        parsedSpecs[entry.key.toString()] = entry.value.toString();
      }
    }

    return Product(
      id: _toInt(json['id']),
      name: (json['name'] ?? json['title'] ?? 'Ürün').toString(),
      tagline: (json['tagline'] ?? json['category'] ?? '').toString(),
      description: (json['description'] ?? 'Ürün açıklaması bulunamadı.').toString(),
      price: _normalizePrice(json['price']),
      currency: (json['currency'] ?? 'USD').toString(),
      imageUrl: (json['image'] ?? json['thumbnail'] ?? '').toString(),
      specs: parsedSpecs,
    );
  }

  static int _toInt(dynamic value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static String _normalizePrice(dynamic value) {
    if (value == null) return r'$0';
    if (value is num) return '\$${value.toStringAsFixed(2)}';
    final text = value.toString().trim();
    return text.startsWith(r'$') ? text : '\$$text';
  }

  double get numericPrice {
    final cleaned = price.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(cleaned) ?? 0;
  }

  String get category {
    final lower = name.toLowerCase();
    if (lower.contains('iphone')) return 'iPhone';
    if (lower.contains('macbook') || lower == 'imac') return 'Mac';
    if (lower.contains('ipad')) return 'iPad';
    if (lower.contains('watch')) return 'Watch';
    if (lower.contains('airpods') || lower.contains('homepod')) return 'Audio';
    return 'Diğer';
  }
}
