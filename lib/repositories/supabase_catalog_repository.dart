import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/product.dart';
import 'catalog_repository.dart';

class SupabaseCatalogRepository implements CatalogRepository {
  SupabaseCatalogRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<List<Product>> fetchProducts() async {
    final response = await _client.from('products').select().order('id');

    return response.map<Product>((row) => Product.fromJson(row)).toList();
  }
}
