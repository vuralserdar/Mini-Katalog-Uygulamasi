import 'package:flutter/foundation.dart';

import '../models/product.dart';

class CartLine {
  const CartLine({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  CartLine copyWith({int? quantity}) {
    return CartLine(product: product, quantity: quantity ?? this.quantity);
  }

  double get lineTotal => product.numericPrice * quantity;
}

class CartController extends ChangeNotifier {
  final Map<int, CartLine> _items = <int, CartLine>{};

  List<CartLine> get items => _items.values.toList(growable: false);
  int get uniqueItemCount => _items.length;
  int get totalQuantity => _items.values.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice => _items.values.fold(0, (sum, item) => sum + item.lineTotal);
  bool get isEmpty => _items.isEmpty;

  void add(Product product) {
    final current = _items[product.id];
    _items[product.id] = current == null
        ? CartLine(product: product, quantity: 1)
        : current.copyWith(quantity: current.quantity + 1);
    notifyListeners();
  }

  void decrease(Product product) {
    final current = _items[product.id];
    if (current == null) return;

    if (current.quantity <= 1) {
      _items.remove(product.id);
    } else {
      _items[product.id] = current.copyWith(quantity: current.quantity - 1);
    }
    notifyListeners();
  }

  void remove(Product product) {
    _items.remove(product.id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
