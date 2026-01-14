import 'package:get/get.dart';
import '../../../data/models/food_model.dart';
import '../../../data/services/api_service.dart';

class HomeController extends GetxController {
  final RxList<Food> popularFoods = <Food>[].obs;
  final RxList<Food> allMenu = <Food>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  Future<void> fetchData() async {
    try {
      isLoading(true);
      final popular = await ApiService.getPopularFoods();
      final all = await ApiService.getAllMenu();
      popularFoods.assignAll(popular);
      allMenu.assignAll(all);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load data: $e');
    } finally {
      isLoading(false);
    }
  }
}
