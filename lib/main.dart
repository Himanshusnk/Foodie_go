import 'package:flutter/widgets.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'config/app_config.dart';
import 'repositories/catalog_repository.dart';
import 'repositories/order_repository.dart';
import 'repositories/supabase_catalog_repository.dart';
import 'repositories/supabase_order_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final config = AppConfig.fromEnvironment();

  CatalogRepository catalogRepository = InMemoryCatalogRepository();
  OrderRepository orderRepository = NoopOrderRepository();

  if (config.hasSupabase) {
    await Supabase.initialize(
      url: config.supabaseUrl,
      anonKey: config.supabaseAnonKey,
    );

    final client = Supabase.instance.client;
    catalogRepository = SupabaseCatalogRepository(client);
    orderRepository = SupabaseOrderRepository(client);
  }

  runApp(
    FoodieGoApp(
      catalogRepository: catalogRepository,
      orderRepository: orderRepository,
      usingSupabase: config.hasSupabase,
    ),
  );
}
