import 'package:flutter_test/flutter_test.dart';

import 'package:foodie_go_flutter/models/product.dart';
import 'package:foodie_go_flutter/state/cart_provider.dart';

void main() {
  group('CartProvider', () {
    const product = Product(
      id: 1,
      name: 'Test Dish',
      price: 100,
      imagePath: '',
      category: 'Main',
      isBestSeller: false,
    );

    test('calculates subtotal, GST and grand total correctly', () {
      final cart = CartProvider();

      cart.add(product);
      cart.add(product);

      expect(cart.itemCount, 2);
      expect(cart.subTotal, 200);
      expect(cart.gstAmount, 30);
      expect(cart.grandTotal, 230);
    });

    test('decrement removes item when quantity reaches zero', () {
      final cart = CartProvider();

      cart.add(product);
      expect(cart.itemCount, 1);

      cart.decrement(product.id);

      expect(cart.itemCount, 0);
      expect(cart.isEmpty, true);
    });
  });
}
