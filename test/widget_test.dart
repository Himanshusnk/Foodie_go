import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:foodie_go_flutter/models/product.dart';
import 'package:foodie_go_flutter/repositories/catalog_repository.dart';
import 'package:foodie_go_flutter/repositories/order_repository.dart';
import 'package:foodie_go_flutter/screens/checkout_screen.dart';
import 'package:foodie_go_flutter/screens/menu_screen.dart';
import 'package:foodie_go_flutter/state/cart_provider.dart';

class FakeCatalogRepository implements CatalogRepository {
  @override
  Future<List<Product>> fetchProducts() async {
    return const [
      Product(
        id: 101,
        name: 'Widget Burger',
        price: 120,
        imagePath: '',
        category: 'Main',
        isBestSeller: true,
      ),
    ];
  }
}

class FakeOrderRepository implements OrderRepository {
  @override
  Future<void> placeOrder(orderDraft) async {}
}

Widget _testApp({required CartProvider cartProvider}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<CartProvider>.value(value: cartProvider),
      Provider<CatalogRepository>(create: (_) => FakeCatalogRepository()),
      Provider<OrderRepository>(create: (_) => FakeOrderRepository()),
    ],
    child: MaterialApp(
      routes: {
        '/': (_) => const MenuScreen(),
        CheckoutScreen.routeName: (_) => const CheckoutScreen(),
      },
    ),
  );
}

void main() {
  testWidgets('product list renders and cart badge updates', (tester) async {
    final cartProvider = CartProvider();

    await tester.pumpWidget(_testApp(cartProvider: cartProvider));
    await tester.pumpAndSettle();

    expect(find.text('Widget Burger'), findsOneWidget);

    await tester.tap(find.text('Add'));
    await tester.pump();

    expect(find.text('1'), findsWidgets);
  });

  testWidgets('checkout validation blocks empty form submission', (
    tester,
  ) async {
    final cartProvider = CartProvider()
      ..add(
        const Product(
          id: 100,
          name: 'Test Item',
          price: 50,
          imagePath: '',
          category: 'Main',
          isBestSeller: false,
        ),
      );

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<CartProvider>.value(value: cartProvider),
          Provider<OrderRepository>(create: (_) => FakeOrderRepository()),
        ],
        child: const MaterialApp(home: CheckoutScreen()),
      ),
    );

    final placeOrderButton = find.byKey(const Key('place_order_button'));
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    await tester.tap(placeOrderButton);
    await tester.pumpAndSettle();

    expect(find.text('Name is required'), findsOneWidget);
    expect(find.text('Phone number is required'), findsOneWidget);
    expect(find.text('Address is required'), findsOneWidget);
  });

  testWidgets('checkout validation blocks invalid phone number length', (
    tester,
  ) async {
    final cartProvider = CartProvider()
      ..add(
        const Product(
          id: 100,
          name: 'Test Item',
          price: 50,
          imagePath: '',
          category: 'Main',
          isBestSeller: false,
        ),
      );

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<CartProvider>.value(value: cartProvider),
          Provider<OrderRepository>(create: (_) => FakeOrderRepository()),
        ],
        child: const MaterialApp(home: CheckoutScreen()),
      ),
    );

    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();

    // Enter name and address
    await tester.enterText(find.byKey(const Key('name_field')), 'John Doe');
    await tester.enterText(find.byKey(const Key('address_field')), '123 Main St');

    // Enter invalid phone number (too short)
    await tester.enterText(find.byKey(const Key('phone_field')), '12345');
    await tester.pump();

    final placeOrderButton = find.byKey(const Key('place_order_button'));
    await tester.tap(placeOrderButton);
    await tester.pumpAndSettle();

    expect(find.text('Phone number must be exactly 10 digits'), findsOneWidget);

    // Enter exactly 10 digits (digits only)
    await tester.enterText(find.byKey(const Key('phone_field')), '1234567890');
    await tester.pump();
    await tester.tap(placeOrderButton);
    await tester.pumpAndSettle();

    expect(find.text('Phone number must be exactly 10 digits'), findsNothing);
  });
}
