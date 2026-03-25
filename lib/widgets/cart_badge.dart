import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../screens/checkout_screen.dart';
import '../state/cart_provider.dart';

class CartBadgeButton extends StatelessWidget {
  const CartBadgeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, _) {
        return Stack(
          children: [
            IconButton(
              tooltip: 'Go to cart',
              onPressed: () {
                Navigator.pushNamed(context, CheckoutScreen.routeName);
              },
              icon: const Icon(Icons.shopping_cart_checkout),
            ),
            if (cart.itemCount > 0)
              Positioned(
                right: 6,
                top: 8,
                child: CircleAvatar(
                  radius: 9,
                  backgroundColor: const Color(0xFFD67D45),
                  child: Text(
                    cart.itemCount.toString(),
                    style: const TextStyle(fontSize: 11, color: Colors.white),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
