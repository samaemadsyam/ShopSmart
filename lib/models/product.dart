class Product {
  final String id;          // معرف المنتج
  final String name;        // اسم المنتج
  final double price;       // السعر
  final String imageUrl;    // صورة المنتج
  final String description; // وصف المنتج

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
  });
}
