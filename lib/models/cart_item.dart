// Archivo: lib/models/cart_item.dart

class CartItemModel {
  final String id;
  final String title;
  final String calories;
  final double price;
  int quantity;
  final String imagePath;
  bool showDelete;

  CartItemModel({
    required this.id,
    required this.title,
    required this.calories,
    required this.price,
    this.quantity = 1,
    required this.imagePath,
    this.showDelete = false,
  });
}

// ¡Esta es nuestra "Base de datos" temporal! 
// Como es global, cualquier pantalla puede verla y modificarla.
final List<CartItemModel> globalCartItems = [];