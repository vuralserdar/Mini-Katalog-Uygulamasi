import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';

import '../models/product.dart';

class ProductLoadResult {
  const ProductLoadResult({
    required this.products,
    required this.loadedFromApi,
  });

  final List<Product> products;
  final bool loadedFromApi;
}

class ProductService {
  static const String apiUrl = 'https://wantapi.com/products.php';

  Future<ProductLoadResult> fetchProducts() async {
    try {
      final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
      final request = await client.getUrl(Uri.parse(apiUrl));
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      final response = await request.close().timeout(const Duration(seconds: 10));
      final body = await response.transform(utf8.decoder).join();
      client.close(force: true);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final products = _parseProducts(body);
        if (products.isNotEmpty) {
          return ProductLoadResult(products: products, loadedFromApi: true);
        }
      }
    } catch (_) {
      // Ağ/API hatasında eğitim projesinin çalışmaya devam etmesi için
      // yerel JSON dosyasına geçilir.
    }

    final fallbackJson = await rootBundle.loadString('assets/data/products.json');
    return ProductLoadResult(
      products: _parseProducts(fallbackJson),
      loadedFromApi: false,
    );
  }

  List<Product> _parseProducts(String source) {
    final decoded = jsonDecode(source);
    final dynamic rawList;

    if (decoded is List) {
      rawList = decoded;
    } else if (decoded is Map<String, dynamic>) {
      rawList = decoded['data'] ?? decoded['products'] ?? const <dynamic>[];
    } else {
      rawList = const <dynamic>[];
    }

    if (rawList is! List) return const <Product>[];

    return rawList
        .whereType<Map>()
        .map((item) => Product.fromJson(Map<String, dynamic>.from(item)))
        .toList(growable: false);
  }
}
