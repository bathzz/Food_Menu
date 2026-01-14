import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:food_menu_app/app/core/core.dart';
import 'package:food_menu_app/app/data/models/items_model.dart';
import 'package:food_menu_app/app/routes/app_routes.dart';

class CategoryItem extends StatelessWidget {
  final Category category;

  const CategoryItem({super.key, required this.category});

  static final Map<String, String> categoryRoutes = {
    'food': Routes.FOOD_CATEGORY,
    'drink': Routes.DRINK_CATEGORY,
    'snack': Routes.SNACK_CATEGORY,
    'dessert': Routes.DESSERT_CATEGORY,
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            final route = categoryRoutes[category.id];
            if (route != null) {
              Get.toNamed(route);
            }
          },
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                category.imagePath,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(category.name, style: AppTextStyles.categoryLabel),
      ],
    );
  }
}
