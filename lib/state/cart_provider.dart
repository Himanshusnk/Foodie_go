import 'package:flutter/foundation.dart';

import '../config/app_config.dart';
import '../models/cart_item.dart';
import '../models/order_draft.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final Map<int, CartItem> _items = <int, CartItem>{};

  List<CartItem> get items => _items.values.toList(growable: false);

  int get itemCount =>
      _items.values.fold<int>(0, (sum, item) => sum + item.quantity);

  bool get isEmpty => _items.isEmpty;

  double get subTotal =>
      _items.values.fold<double>(0, (sum, item) => sum + item.lineTotal);

  double get gstAmount => subTotal * AppConfig.gstRate;

  double get grandTotal => subTotal + gstAmount;

  void add(Product product) {
    final existing = _items[product.id];
    if (existing != null) {
      existing.quantity += 1;
    } else {
      _items[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners();
  }

  void increment(int productId) {
    final item = _items[productId];
    if (item == null) return;
    item.quantity += 1;
    notifyListeners();
  }

  void decrement(int productId) {
    final item = _items[productId];
    if (item == null) return;

    item.quantity -= 1;
    if (item.quantity <= 0) {
      _items.remove(productId);
    }
    notifyListeners();
  }

  void remove(int productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  OrderDraft toOrderDraft({
    required String customerName,
    required String phone,
    required String address,
  }) {
    return OrderDraft(
      customerName: customerName,
      phone: phone,
      address: address,
      subTotal: subTotal,
      gstAmount: gstAmount,
      grandTotal: grandTotal,
      items: items,
    );
  }
}
