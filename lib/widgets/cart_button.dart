import 'package:flutter/material.dart';

import '../screens/cart_screen.dart';
import '../state/cart_controller.dart';

class CartButton extends StatelessWidget {
  const CartButton({required this.cartController, super.key});

  final CartController cartController;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: cartController,
      builder: (context, _) {
        return IconButton(
          tooltip: 'Sepet',
          onPressed: () => Navigator.pushNamed(context, CartScreen.routeName),
          icon: Badge(
            isLabelVisible: cartController.totalQuantity > 0,
            label: Text('${cartController.totalQuantity}'),
            child: const Icon(Icons.shopping_bag_outlined),
          ),
        );
      },
    );
  }
}
