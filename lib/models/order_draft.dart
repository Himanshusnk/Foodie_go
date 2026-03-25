import 'cart_item.dart';

class OrderDraft {
  const OrderDraft({
    required this.customerName,
    required this.phone,
    required this.address,
    required this.subTotal,
    required this.gstAmount,
    required this.grandTotal,
    required this.items,
  });

  final String customerName;
  final String phone;
  final String address;
  final double subTotal;
  final double gstAmount;
  final double grandTotal;
  final List<CartItem> items;
}
