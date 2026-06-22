import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/cart_controller.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_image.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({
    required this.product,
    required this.cartController,
    super.key,
  });

  static const String routeName = '/product-detail';

  final Product product;
  final CartController cartController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürün Detayı'),
        actions: [CartButton(cartController: cartController)],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                children: [
                  AspectRatio(
                    aspectRatio: 1.15,
                    child: Hero(
                      tag: 'product-${product.id}',
                      child: ProductImage(
                        url: product.imageUrl,
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    product.name,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.tagline,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.black54,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    product.price,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: const Color(0xFF0066CC),
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Açıklama',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          height: 1.55,
                          color: Colors.black87,
                        ),
                  ),
                  if (product.specs.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    Text(
                      'Özellikler',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: product.specs.entries
                          .map(
                            (entry) => Chip(
                              avatar: const Icon(Icons.check_circle_outline, size: 17),
                              label: Text('${_label(entry.key)}: ${entry.value}'),
                            ),
                          )
                          .toList(growable: false),
                    ),
                  ],
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Color(0xFFE5E5E7))),
              ),
              child: SafeArea(
                top: false,
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton.icon(
                    onPressed: () {
                      cartController.add(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${product.name} sepete eklendi.')),
                      );
                    },
                    icon: const Icon(Icons.shopping_bag_outlined),
                    label: const Text('Sepete Ekle'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _label(String key) {
    const labels = <String, String>{
      'chip': 'İşlemci',
      'material': 'Malzeme',
      'camera': 'Kamera',
      'display': 'Ekran',
      'battery': 'Pil',
      'weight': 'Ağırlık',
      'ports': 'Bağlantılar',
      'audio': 'Ses',
      'case': 'Kasa',
      'feature': 'Özellik',
    };
    return labels[key.toLowerCase()] ?? key;
  }
}
