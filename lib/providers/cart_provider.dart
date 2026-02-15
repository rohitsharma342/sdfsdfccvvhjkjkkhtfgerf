import 'package:flutter/material.dart';
import '../data/models/product.dart';
import '../data/models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => _items.fold(0, (sum, item) => sum + item.totalPrice);

  double get totalSavings => _items.fold(0, (sum, item) {
    return sum + ((item.product.originalPrice - item.product.price) * item.quantity);
  });

  bool isInCart(String productId) {
    return _items.any((item) => item.product.id == productId);
  }

  int getQuantity(String productId) {
    final item = _items.where((item) => item.product.id == productId).firstOrNull;
    return item?.quantity ?? 0;
  }

  void addToCart(Product product, {int quantity = 1}) {
    final existingIndex = _items.indexWhere((item) => item.product.id == product.id);

    if (existingIndex >= 0) {
      _items[existingIndex].quantity += quantity;
    } else {
      _items.add(CartItem(product: product, quantity: quantity));
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void incrementQuantity(String productId) {
    final item = _items.where((item) => item.product.id == productId).firstOrNull;
    if (item != null && item.quantity < item.product.stock) {
      item.incrementQuantity();
      notifyListeners();
    }
  }

  void decrementQuantity(String productId) {
    final item = _items.where((item) => item.product.id == productId).firstOrNull;
    if (item != null) {
      if (item.quantity > 1) {
        item.decrementQuantity();
      } else {
        removeFromCart(productId);
      }
      notifyListeners();
    }
  }

  void updateQuantity(String productId, int quantity) {
    if (quantity < 1) return;
    final item = _items.where((item) => item.product.id == productId).firstOrNull;
    if (item != null && quantity <= item.product.stock) {
      item.quantity = quantity;
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}