import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:food_menu_app/app/modules/category/controllers/category_controller.dart';
import 'package:food_menu_app/app/widgets/product_card_widget.dart';
import 'package:food_menu_app/app/core/core.dart';

class DessertView extends GetView<CategoryController> {
  const DessertView({super.key});

  @override
  String? get tag => 'dessert';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.background,
        title: const Text(
          "Desserts",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        shape: const Border(
          bottom: BorderSide(
            width: 1,
            color: Color.fromARGB(255, 224, 224, 224),
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.items.isEmpty) {
          return const Center(child: Text("No items available"));
        }
        return GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          itemCount: controller.items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            return ProductCard(item: controller.items[index]);
          },
        );
      }),
    );
  }
}