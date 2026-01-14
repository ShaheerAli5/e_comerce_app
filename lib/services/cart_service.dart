import '../models/cart_item.dart';
import '../models/product.dart';

class CartService {
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  void addToCart(Product product, {String size = '', String color = ''}) {
    final existingIndex = _items.indexWhere(
      (item) => item.product.id == product.id &&
          item.selectedSize == size &&
          item.selectedColor == color,
    );

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(
        product: product,
        quantity: 1,
        selectedSize: size.isNotEmpty ? size : product.sizes.first,
        selectedColor: color.isNotEmpty ? color : product.colors.first,
      ));
    }
  }

  void removeFromCart(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
    }
  }

  void updateQuantity(int index, int quantity) {
    if (index >= 0 && index < _items.length) {
      if (quantity <= 0) {
        removeFromCart(index);
      } else {
        _items[index].quantity = quantity;
      }
    }
  }

  void clearCart() {
    _items.clear();
  }
}

