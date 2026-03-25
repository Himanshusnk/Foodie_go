import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'repositories/catalog_repository.dart';
import 'repositories/order_repository.dart';
import 'screens/about_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/home_screen.dart';
import 'screens/menu_screen.dart';
import 'state/cart_provider.dart';
import 'theme/app_theme.dart';

class FoodieGoApp extends StatelessWidget {
  const FoodieGoApp({
    super.key,
    required this.catalogRepository,
    required this.orderRepository,
    required this.usingSupabase,
  });

  final CatalogRepository catalogRepository;
  final OrderRepository orderRepository;
  final bool usingSupabase;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        Provider.value(value: catalogRepository),
        Provider.value(value: orderRepository),
      ],
      child: MaterialApp(
        title: 'Foodie Go',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        routes: {
          HomeScreen.routeName: (_) => HomeScreen(usingSupabase: usingSupabase),
          MenuScreen.routeName: (_) => const MenuScreen(),
          CheckoutScreen.routeName: (_) => const CheckoutScreen(),
          AboutScreen.routeName: (_) => const AboutScreen(),
        },
        initialRoute: HomeScreen.routeName,
      ),
    );
  }
}
