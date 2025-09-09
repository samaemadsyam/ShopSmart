import 'package:flutter/material.dart';



//أي زرار أساسي في التطبيق (زي زرار "Checkout" في السلة أو "Add to Cart" في تفاصيل المنتج).
class PrimaryButton extends StatelessWidget {
  final String text;        // النص اللي هيظهر على الزرار
  final VoidCallback? onPressed; // الدالة اللي هتتنفذ عند الضغط

  const PrimaryButton({super.key, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed, // لما يضغط على الزرار
      child: Text(text),    // النص اللي جاي من بره
    );
  }
}
