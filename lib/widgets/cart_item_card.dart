import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_item.dart';
import '../providers/cart_provider.dart';
import 'quantity_stepper.dart';


//في صفحه CartScreen
class CartItemCard extends StatelessWidget {
  final CartItem item; // عنصر واحد من السلة (بيحتوي على المنتج + الكمية + الحجم)

  const CartItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    // نجيب الـ CartProvider علشان نقدر نعدل في السلة (زيادة/نقصان/حذف)
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            // ✅ صورة المنتج
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                item.product.imageUrl,
                width: 78,
                height: 78,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) {
                  return Container(
                    width: 78,
                    height: 78,
                    color: Colors.grey.shade200,
                    child: const Icon(Icons.image),
                  );
                },
              ),
            ),

            const SizedBox(width: 12),

            // ✅ تفاصيل المنتج (الاسم - المقاس - السعر)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,// لون النص
                children: [
                  Text(item.product.name,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      // المقاس
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text('Size ${item.size}'),
                      ),
                      const SizedBox(width: 8),
                      // السعر
                      Text(
                        '£${item.product.price.toStringAsFixed(2)}',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ✅ الكمية + زرار الحذف
            Column(
              children: [
                // زرار + / -
                QuantityStepper(
                  value: item.quantity,
                  onMinus: () => cart.decreaseQuantity(item),// زرار -
                  onPlus: () => cart.increaseQuantity(item),// زرار +
                ),
                // زرار الحذف
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => cart.removeItem(item),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
