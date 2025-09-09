import 'product.dart';

class CartItem {
  final Product product; // المنتج
  final String size;     // المقاس
  int quantity;          // الكمية

  CartItem({
    required this.product,
    required this.size,
    this.quantity = 1, // الافتراضي 1
  });

  // ✅ حساب المجموع = السعر × الكمية
  double get total => product.price * quantity;
}
