import 'package:get/get.dart';
import 'package:food_menu_app/app/modules/category/controllers/category_controller.dart';

class CategoryBinding extends Bindings {
  @override
  void dependencies() {
    // These will be used with tags in AppPages
    Get.lazyPut(() => CategoryController(type: CategoryType.food), tag: 'food');
    Get.lazyPut(() => CategoryController(type: CategoryType.drink), tag: 'drink');
    Get.lazyPut(() => CategoryController(type: CategoryType.snack), tag: 'snack');
    Get.lazyPut(() => CategoryController(type: CategoryType.dessert), tag: 'dessert');
  }
}
