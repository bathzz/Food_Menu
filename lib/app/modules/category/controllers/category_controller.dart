import 'package:get/get.dart';
import 'package:food_menu_app/app/data/models/food_model.dart';
import 'package:food_menu_app/app/data/services/api_service.dart';

enum CategoryType { food, drink, snack, dessert }

class CategoryController extends GetxController {
  final CategoryType type;
  CategoryController({required this.type});

  var items = <Food>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchItems();
  }

  Future<void> fetchItems() async {
    try {
      isLoading(true);
      List<Food> data;
      switch (type) {
        case CategoryType.food:
          data = await ApiService.getFoods();
          break;
        case CategoryType.drink:
          data = await ApiService.getDrinks();
          break;
        case CategoryType.snack:
          data = await ApiService.getSnacks();
          break;
        case CategoryType.dessert:
          data = await ApiService.getDesserts();
          break;
      }
      items.assignAll(data);
    } catch (e) {
      Get.snackbar("Error", "Failed to load ${type.name}");
    } finally {
      isLoading(false);
    }
  }
}
