import 'package:get/get.dart';
import 'package:food_menu_app/app/modules/home/controllers/home_controller.dart';
import 'package:food_menu_app/app/modules/cart/controllers/cart_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
    // CartController is usually permanent in main, but lazyPut here for safety if not.
    if (!Get.isRegistered<CartController>()) {
      Get.lazyPut(() => CartController());
    }
  }
}
