import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:food_menu_app/app/modules/category/controllers/category_controller.dart';
import 'package:food_menu_app/app/widgets/drink_card_widget.dart';

class DrinkView extends GetView<CategoryController> {
  const DrinkView({super.key});

  @override
  String? get tag => 'drink';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 249, 249, 249),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        title: const Text(
          "Drinks",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        shape: const Border(
          bottom: BorderSide(
            width: 1,
            color: Color.fromARGB(255, 227, 227, 227),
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
            return DrinkCardWidget(item: controller.items[index]);
          },
        );
      }),
    );
  }
}
