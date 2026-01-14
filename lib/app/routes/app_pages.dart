import 'package:get/get.dart';
import 'package:food_menu_app/app/modules/home/bindings/home_binding.dart';
import 'package:food_menu_app/app/modules/home/views/home_view.dart';
import 'package:food_menu_app/app/modules/cart/views/cart_view.dart';
import 'package:food_menu_app/app/modules/cart/views/order_detail_view.dart';
import 'package:food_menu_app/app/widgets/main_background_wrapper.dart';
import 'package:food_menu_app/app/modules/details/views/detail_view.dart';
import 'package:food_menu_app/app/modules/details/views/drink_detail_view.dart';
import 'package:food_menu_app/app/modules/category/views/food_view.dart';
import 'package:food_menu_app/app/modules/category/views/drink_view.dart';
import 'package:food_menu_app/app/modules/category/views/snack_view.dart';
import 'package:food_menu_app/app/modules/category/views/dessert_view.dart';
import 'package:food_menu_app/app/modules/home/views/search_view.dart';
import 'package:food_menu_app/app/modules/category/bindings/category_binding.dart';
import 'package:food_menu_app/app/modules/home/bindings/search_binding.dart';
import 'package:food_menu_app/app/routes/app_routes.dart';

class AppPages {
  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: Routes.HOME,
      page: () => const MainBackgroundWrapper(child: HomeView()),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.CART,
      page: () => const CartView(),
    ),
    GetPage(
      name: Routes.ORDER_DETAIL,
      page: () => const OrderDetailView(),
    ),
    GetPage(
      name: Routes.DETAILS,
      page: () => const DetailView(),
    ),
    GetPage(
      name: Routes.DRINK_DETAILS,
      page: () => const DrinkDetailView(),
    ),
    GetPage(
      name: Routes.FOOD_CATEGORY,
      page: () => const FoodView(),
      binding: CategoryBinding(),
    ),
    GetPage(
      name: Routes.DRINK_CATEGORY,
      page: () => const DrinkView(),
      binding: CategoryBinding(),
    ),
    GetPage(
      name: Routes.SNACK_CATEGORY,
      page: () => const SnackView(),
      binding: CategoryBinding(),
    ),
    GetPage(
      name: Routes.DESSERT_CATEGORY,
      page: () => const DessertView(),
      binding: CategoryBinding(),
    ),
    GetPage(
      name: Routes.SEARCH,
      page: () => const SearchView(),
      binding: SearchBinding(),
    ),
  ];
}
