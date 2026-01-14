import 'package:get/get.dart';
import 'package:food_menu_app/app/modules/home/controllers/search_controller.dart';

class SearchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SearchController>(() => SearchController());
  }
}
