import 'package:get/get.dart';
import 'package:food_menu_app/app/data/models/food_model.dart';
import 'package:food_menu_app/app/data/services/api_service.dart';

class SearchController extends GetxController {
  final _allFoods = <Food>[].obs;
  final filteredFoods = <Food>[].obs;
  final isLoading = true.obs;
  final errorMessage = RxnString();
  final searchQuery = "".obs;

  @override
  void onInit() {
    super.onInit();
    loadFoods();
  }

  Future<void> loadFoods() async {
    try {
      isLoading.value = true;
      final foods = await ApiService.getAllMenu();
      _allFoods.value = foods;
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = "Failed to load foods";
    }
  }

  void filterFoods(String query) {
    searchQuery.value = query;
    if (query.isEmpty) {
      filteredFoods.clear();
      return;
    }

    final lowerCaseQuery = query.toLowerCase();
    filteredFoods.value = _allFoods.where((food) {
      final name = food.name?.toLowerCase() ?? '';
      return name.contains(lowerCaseQuery);
    }).toList();
  }
}
