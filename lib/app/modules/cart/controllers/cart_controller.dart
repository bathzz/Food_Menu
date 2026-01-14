import 'package:food_menu_app/app/data/models/food_model.dart';
import 'package:get/get.dart';
import 'package:food_menu_app/app/data/models/cart_item.dart';


class CartController extends GetxController {
  static CartController get to => Get.find();
  static CartController get instance => Get.find();

  final RxList<CartItem> _cartItems = <CartItem>[].obs;

  List<CartItem> get items => _cartItems;

  void addToCart(Food food, {int quantity = 1}) {
    int index = _cartItems.indexWhere((item) {
      if (item.food.id != null && food.id != null) {
        if (item.food.id != food.id) return false;
        return item.food.name == food.name;
      }
      return item.food.name == food.name && item.food.price == food.price;
    });

    if (index != -1) {
      _cartItems[index].quantity += quantity;
      _cartItems.refresh();
    } else {
      _cartItems.add(CartItem(food: food, quantity: quantity));
    }
  }

  void removeCartItem(CartItem item) {
    _cartItems.remove(item);
  }

  void clearCart() {
    _cartItems.clear();
  }

  void incrementQuantity(CartItem item) {
    item.quantity++;
    _cartItems.refresh();
  }

  void decrementQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
      _cartItems.refresh();
    } else {
      _cartItems.remove(item);
    }
  }

  double get totalPrice {
    return _cartItems.fold(0, (total, item) {
      double price = 0;
      if (item.food.price != null) {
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
