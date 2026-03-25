import '../models/order_draft.dart';

abstract class OrderRepository {
  Future<void> placeOrder(OrderDraft orderDraft);
}

class NoopOrderRepository implements OrderRepository {
  @override
  Future<void> placeOrder(OrderDraft orderDraft) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
  }
}
