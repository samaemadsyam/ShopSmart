import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  final Map<String, CartItem> _items = {}; // key = productId-size

  Map<String, CartItem> get items => _items;

  // ✅ إضافة منتج للسلة
  void addToCart(Product product, String size) {
    final key = "${product.id}-$size";
    if (_items.containsKey(key)) {
      _items[key]!.quantity++; // لو المنتج موجود زوّد الكمية
    } else {
      _items[key] = CartItem(product: product, size: size);
    }
    notifyListeners();
  }

  // ✅ حذف منتج
  void removeItem(CartItem item) {
    _items.removeWhere((key, value) => value == item);
    notifyListeners();
  }

  // ✅ زيادة الكمية
  void increaseQuantity(CartItem item) {
    item.quantity++;
    notifyListeners();
  }

  // ✅ تقليل الكمية أو حذف المنتج لو وصلت لـ 1
  void decreaseQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      removeItem(item);
    }
    notifyListeners();
  }

  // ✅  (بدون شحن)
  double get subTotal =>
      _items.values.fold(0, (sum, item) => sum + item.total);

  // ✅ الشحن
  double get shipping => _items.isEmpty ? 0 : 10.0;

  // ✅ المجموع الكلي
  double get grandTotal => subTotal + shipping;

  // ✅ تفريغ السلة
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
