import 'package:flutter/material.dart';
import '../models/product.dart';
import '../screens/product_detail_screen.dart';



//ما تضغط عليه → يفتح ProductDetailScreen.
class ProductCard extends StatelessWidget {
  final Product product; // المنتج نفسه

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // لما يضغط على الكارت → يفتح صفحة تفاصيل المنتج
      onTap: () => Navigator.pushNamed(
        context,
        ProductDetailScreen.routeName,
        arguments: product,
      ),

      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        elevation: 3,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //  صورة المنتج
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                child: Image.asset(
                  product.imageUrl,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
            //  اسم المنتج
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                product.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            //  السعر
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text('£${product.price.toStringAsFixed(2)}'),
            ),
          ],
        ),
      ),
    );
  }
}
