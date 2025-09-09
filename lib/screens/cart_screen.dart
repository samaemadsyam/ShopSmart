import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/cart_item_card.dart';
import 'checkout_screen.dart';



// 3 شاشة السلة
class CartScreen extends StatelessWidget {
  static const routeName = '/cart'; // اسم المسار للشاشة
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context); // جلب بيانات السلة من Provider

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'), // عنوان الشاشة
        actions: [
          if (cart.items.isNotEmpty) // لو في منتجات
            TextButton(
              onPressed: cart.clearCart, // مسح السلة كلها
              child: const Text(
                'Clear',
                style: TextStyle(color: Colors.red), // لون زر المسح
              ),
            )
        ],
      ),
      // لو السلة فاضية يطلع رسالة، غير كده يعرض المنتجات
      body: cart.items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : Column(
              children: [
                Expanded(
                  // عرض كل العناصر في السلة
                  child: ListView.builder(
                    padding: const EdgeInsets.only(top: 8, bottom: 8),
                    itemCount: cart.items.length, // عدد العناصر
                    itemBuilder: (context, index) {
                      final item = cart.items.values.toList()[index]; // عنصر واحد
                      return CartItemCard(item: item); // بطاقة العنصر
                    },
                  ),
                ),
                // الجزء الخاص بالمجموع + الشحن + الإجمالي
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 8,
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Text('Subtotal'), //المجموع قبل الشحن
                          const Spacer(),
                          Text('£${cart.subTotal.toStringAsFixed(2)}'),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Text('Shipping'), // الشحن
                          const Spacer(),
                          Text('£${cart.shipping.toStringAsFixed(2)}'),
                        ],
                      ),
                      const Divider(height: 20),
                      Row(
                        children: [
                          const Text(
                            'Total', // الإجمالي
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const Spacer(),
                          Text(
                            '£${cart.grandTotal.toStringAsFixed(2)}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // زر الذهاب للدفع
                      ElevatedButton(
                        onPressed: cart.items.isEmpty
                            ? null
                            : () => Navigator.pushNamed(
                                  context,
                                  CheckoutScreen.routeName,
                                ),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size.fromHeight(50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Checkout',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
