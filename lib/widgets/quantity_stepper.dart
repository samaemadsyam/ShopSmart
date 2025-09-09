import 'package:flutter/material.dart';



//علشان تقدر تزود أو تقلل الكمية (+ / -) لمنتج موجود في السلة.
class QuantityStepper extends StatelessWidget {
  final int value;           // الكمية الحالية
  final VoidCallback onMinus; // لما يضغط على زرار -
  final VoidCallback onPlus;  // لما يضغط على زرار +

  const QuantityStepper({
    super.key,
    required this.value,
    required this.onMinus,
    required this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // زرار -
        IconButton(onPressed: onMinus, icon: const Icon(Icons.remove)),
        // الكمية
        Text('$value'),
        // زرار +
        IconButton(onPressed: onPlus, icon: const Icon(Icons.add)),
      ],
    );
  }
}
