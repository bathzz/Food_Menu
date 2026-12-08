import 'package:flutter_test/flutter_test.dart';
import 'package:food_menu_app/app/data/models/food_model.dart';

void main() {
  test('parses a Laravel food response', () {
    final food = Food.fromJson({
      'id': 1,
      'name': 'Amok Trey',
      'description': 'Traditional Khmer fish curry',
      'price': 5.5,
      'rating': 4.8,
    });

    expect(food.id, 1);
    expect(food.name, 'Amok Trey');
    expect(food.price, '5.5');
    expect(food.rating, 4.8);
  });
}
