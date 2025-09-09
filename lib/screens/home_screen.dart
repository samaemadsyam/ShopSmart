import 'package:flutter/material.dart';
import '../widgets/product_card.dart';
import '../mock/mock_products.dart';

// 1 الشاشة الرئيسية
class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✅ AppBar فيه اسم المستخدم وصورة
      appBar: AppBar(
        title: const Text.rich(// ✅ اسم المستخدم
          TextSpan(
            text: '      Hello\n',
            children: [
              TextSpan(
                text: 'Sama Emad',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ],
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0, top: 10),
            child: CircleAvatar(// صورة المستخدم
              radius: 16,
              backgroundImage: AssetImage('images/avatar.png'), // صورة المستخدم
            ),
          )
        ],
      ),

      // ✅ شبكة المنتجات
      body: Column(
        children: [
          const SizedBox(height: 20),
          Expanded(// عرض كل المنتجات
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),// مسافة بين الصفوف
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // عدد الأعمدة
                crossAxisSpacing: 16,// مسافة بين الأعمدة
                mainAxisSpacing: 16,// مسافة بين الصفوف
                childAspectRatio: 0.75, // نسبة الطول للعرض
              ),
              itemCount: mockProducts.length, // عدد المنتجات
              itemBuilder: (context, index) {
                final product = mockProducts[index];// المنتج
                return ProductCard(product: product); // عرض كل منتج
              },
            ),
          ),
        ],
      ),

      //  الـ شريط التنقل السفلي 
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,// الصفحة الحالية
        type: BottomNavigationBarType.fixed,// نوع الشريط
        selectedItemColor: Theme.of(context).primaryColor,// لون الصفحة الحالية
        unselectedItemColor: Colors.grey,
        // // showSelectedLabels: false,
        // showUnselectedLabels: false,
        
        items: const [// عناصر الشريط
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            //  أيقونة العربة مع عداد صغير فوقها
            icon: Stack(
              children: [
                Icon(Icons.shopping_cart_outlined), // أيقونة السلة
                Positioned(
                  right: 0, // مكان الدائرة الحمراء
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.red,
                    child: Text(
                      '2', // عدد المنتجات (مثال ثابت)
                      style: TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
