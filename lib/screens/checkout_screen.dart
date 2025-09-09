import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';



// 4 شاشة الدفع
class CheckoutScreen extends StatefulWidget {
  static const routeName = '/checkout';
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String selectedPayment = 'card'; // طريقة الدفع الافتراضية

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context); // جلب بيانات السلة

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          //  عنوان التوصيل
          const Text(
            'Delivery Address',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Card(// بطاقة العنوان
            child: ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text('62 High Rd, Wood Green'),
              subtitle: const Text('London N22 6DH'),
              trailing: TextButton(onPressed: () {}, child: const Text('Change')),
            ),
          ),
          const SizedBox(height: 16),

          //  اختيار الدفع
          const Text(
            'Payment Method',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Card(
            child: Column(
              children: [
                RadioListTile<String>(
                  value: 'card',
                  groupValue: selectedPayment,
                  onChanged: (v) => setState(() => selectedPayment = v!),
                  title: const Text('Master / Visa'),
                  subtitle: const Text('**** 3426'),
                  secondary: const Icon(Icons.credit_card),
                ),
                const Divider(height: 0),
                RadioListTile<String>(
                  value: 'apple',
                  groupValue: selectedPayment,
                  onChanged: (v) => setState(() => selectedPayment = v!),
                  title: const Text('Apple Pay'),
                  subtitle: const Text('Pay with Apple'),
                  secondary: const Icon(Icons.phone_iphone),
                ),
                const Divider(height: 0),
                RadioListTile<String>(
                  value: 'vpay',
                  groupValue: selectedPayment,
                  onChanged: (v) => setState(() => selectedPayment = v!),// طريقة الدفع
                  title: const Text('V Pay'),
                  subtitle: const Text('•••• 9010'),
                  secondary: const Icon(Icons.account_balance_wallet_outlined),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // ملخص الطلب
          const Text(
            'Order Summary',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: cart.items.entries.map((entry) {// عرض كل عنصر في السلة
                final e = entry.value;// المنتج
                return ListTile(
                  leading: ClipRRect(// صورة المنتج
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      e.product.imageUrl,
                      width: 48,
                      height: 48,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(e.product.name),//  اسم المنتج
                  subtitle: Text('Size ${e.size}  •  Qty ${e.quantity}'),//  المقاس والكمية
                  trailing: Text('£${e.total.toStringAsFixed(2)}'),//  السعر
                );
              }).toList(),//  قائمة العناصر
            ),
          ),
          const SizedBox(height: 12),

          //  الإجمالي النهائي
          Row(
            children: [
              const Text(
                'Total',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const Spacer(),
              Text(
                '£${cart.grandTotal.toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 12),

          //  زر الدفع
          ElevatedButton(
            onPressed: cart.items.isEmpty
                ? null
                : () {
                    // رسالة نجاح وهمية
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Payment successful (demo)'),
                      ),
                    );
                    cart.clearCart(); // مسح السلة
                    Navigator.popUntil(context, ModalRoute.withName('/')); // رجوع للصفحة الرئيسية
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF67952),
              minimumSize: const Size.fromHeight(50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text(
              'Pay Now',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
