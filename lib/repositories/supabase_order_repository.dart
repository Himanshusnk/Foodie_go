import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/order_draft.dart';
import 'order_repository.dart';

class SupabaseOrderRepository implements OrderRepository {
  SupabaseOrderRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<void> placeOrder(OrderDraft orderDraft) async {
    final orderResponse = await _client
        .from('orders')
        .insert({
          'customer_name': orderDraft.customerName,
          'phone': orderDraft.phone,
          'address': orderDraft.address,
          'subtotal': orderDraft.subTotal,
          'gst': orderDraft.gstAmount,
          'grand_total': orderDraft.grandTotal,
        })
        .select('id')
        .single();

    final orderId = orderResponse['id'] as int;

    final items = orderDraft.items
        .map(
          (item) => {
            'order_id': orderId,
            'product_id': item.product.id,
            'item_name': item.product.name,
            'price': item.product.price,
            'quantity': item.quantity,
            'item_total': item.lineTotal,
          },
        )
        .toList();

    await _client.from('order_items').insert(items);
  }
}
