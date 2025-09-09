import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';

// 2 شاشة تفاصيل المنتج
class ProductDetailScreen extends StatefulWidget {
  static const routeName = '/product-detail';
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String selectedSize = "M"; // المقاس الافتراضي

  @override
  Widget build(BuildContext context) {
    //  المنتج المستلم من الشاشة السابقة
    final product = ModalRoute.of(context)!.settings.arguments as Product;

    //  نسخة من CartProvider
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: Text(product.name)), // اسم المنتج
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //  صورة المنتج
          Image.asset(product.imageUrl,
              height: 300, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(product.description), // وصف المنتج
          ),
          const SizedBox(height: 10),

          //  اختيار المقاس
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: ["S", "M", "L", "XL"].map((size) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(size),
                    selected: selectedSize == size, // هل المقاس مختار؟
                    onSelected: (_) => setState(() => selectedSize = size),
                  ),
                );
              }).toList(),
            ),
          ),
          const Spacer(),

          // زر إضافة للسلة
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                cart.addToCart(product, selectedSize); // إضافة للسلة
                Navigator.pushNamed(context, CartScreen.routeName); // فتح السلة
              },
              child: const Text("Add to Cart"),
            ),
          ),
        ],
      ),
    );
  }
}
