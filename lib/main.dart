// استيراد مكتبة Flutter الخاصة بالـ UI
import 'package:flutter/material.dart';
// استيراد مكتبة Provider لإدارة الحالة (state management)
import 'package:provider/provider.dart';
// استيراد الثيم المخصص
import 'theme/app_theme.dart';
// استيراد الـ Provider الخاص بعربة التسوق (Cart)
import 'providers/cart_provider.dart';
// استيراد الشاشات
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/home_screen.dart'; // ✅ الشاشة الرئيسية

// نقطة البداية للتطبيق
void main() {
  runApp(const MyApp()); // تشغيل التطبيق
}

// التطبيق الرئيسي
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ChangeNotifierProvider بيغلف التطبيق بالكامل
    // علشان أي Widget يقدر يسمع لتغييرات CartProvider
    return ChangeNotifierProvider(
      create: (_) => CartProvider(), //  إنشاء نسخة من CartProvider
      child: MaterialApp(
        debugShowCheckedModeBanner: false, // إلغاء شعار debug
        title: 'Fashion Shop', // عنوان التطبيق
        theme: AppTheme.lightTheme, // تطبيق الثيم المخصص
        initialRoute: '/', //  أول شاشة تتفتح (HomeScreen)
        routes: {
          '/': (_) => const HomeScreen(), // الشاشة الرئيسية
          CartScreen.routeName: (_) => const CartScreen(), // شاشة السلة
          CheckoutScreen.routeName: (_) => const CheckoutScreen(), // شاشة الدفع
          ProductDetailScreen.routeName: (_) => const ProductDetailScreen(), // شاشة تفاصيل المنتج
        },
      ),
    );
  }
}
