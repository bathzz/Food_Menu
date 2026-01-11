import 'package:flutter/material.dart';
import 'package:food_menu_app/models/card_item.dart';
import 'package:food_menu_app/models/food_model.dart';

class CartController extends ChangeNotifier {
  // Singleton pattern
  static final CartController instance = CartController._();
  CartController._();

  final List<CartItem> _cartItems = [];

  List<CartItem> get items => _cartItems;

  void addToCart(Food food, {int quantity = 1}) {
    // Check if item already exists
    int index = _cartItems.indexWhere((item) {
      // 1. If both have IDs, check if IDs match
      if (item.food.id != null && food.id != null) {
        // If IDs don't match, it's definitely not the same item
        if (item.food.id != food.id) return false;
        
        // If IDs DO match, check Name to ensure they are actually the same product
        // (This handles cases where different categories use the same IDs, e.g. Snack #1 vs Food #1)
        return item.food.name == food.name;
      }

      // 2. If one or both lack IDs, fallback to Name + Price match
      return item.food.name == food.name && item.food.price == food.price;
    });

    if (index != -1) {
      _cartItems[index].quantity += quantity;
    } else {
      _cartItems.add(CartItem(food: food, quantity: quantity));
    }
    notifyListeners();
  }

  void removeCartItem(CartItem item) {
    _cartItems.remove(item);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  void incrementQuantity(CartItem item) {
    item.quantity++;
    notifyListeners();
  }

  void decrementQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      // If quantity is 1 and decrement is called, remove the item
      _cartItems.remove(item);
    }
    notifyListeners();
  }

  double get totalPrice {
    return _cartItems.fold(0, (total, item) {
      double price = 0;
      if (item.food.price != null) {
        // Remove currency symbols if present and parse
        String priceStr = item.food.price!.replaceAll(RegExp(r'[^0-9.]'), '');
        price = double.tryParse(priceStr) ?? 0;
      }
      return total + (price * item.quantity);
    });
  }

  int get totalQuantity {
    return _cartItems.fold(0, (total, item) => total + item.quantity);
  }
}
