abstract class Routes {
  static const HOME = '/home';
  static const CART = '/cart';
  static const DETAILS = '/details';
  static const DRINK_DETAILS = '/drink-details';
  static const FOOD_CATEGORY = '/food-category';
  static const DRINK_CATEGORY = '/drink-category';
  static const DESSERT_CATEGORY = '/dessert-category';
  static const SNACK_CATEGORY = '/snack-category';
  static const ORDER_DETAIL = '/order-detail';
  static const SEARCH = '/search';
}

abstract class AppRoutes {
  static const INITIAL = Routes.HOME;
}
