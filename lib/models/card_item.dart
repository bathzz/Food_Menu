

import 'package:food_menu_app/app/data/models/food_model.dart';

class CartItem {
  final Food food;
  int quantity;

  CartItem({
    required this.food,
    this.quantity = 1,
  });
}
