import 'package:flutter/material.dart' hide SearchController;
import 'package:get/get.dart';
import 'package:food_menu_app/app/core/core.dart';
import 'package:food_menu_app/app/modules/home/controllers/search_controller.dart';
import 'package:food_menu_app/app/widgets/product_card_widget.dart';

class SearchView extends GetView<SearchController> {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: TextField(
          autofocus: true,
          decoration: InputDecoration(
            hintText: "Search by name",
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.grey.shade500),
          ),
          onChanged: controller.filterFoods,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        shape: const Border(
          bottom: BorderSide(
            width: 1,
            color: Color.fromARGB(255, 238, 238, 238),
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (controller.errorMessage.value != null) {
          return Center(child: Text(controller.errorMessage.value!));
        }

        if (controller.filteredFoods.isEmpty) {
          return Center(
            child: Text(
              controller.searchQuery.isEmpty
                  ? "Type to search"
                  : "No items found",
              style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: GridView.builder(
            itemCount: controller.filteredFoods.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (context, index) {
              return ProductCard(item: controller.filteredFoods[index]);
            },
          ),
        );
      }),
    );
  }
}
