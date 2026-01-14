import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:food_menu_app/app/core/core.dart';
import 'package:food_menu_app/app/data/models/food_model.dart';
import 'package:food_menu_app/app/modules/cart/controllers/cart_controller.dart';
import 'package:food_menu_app/app/routes/app_routes.dart';

class DrinkCardWidget extends StatelessWidget {
  final Food item;

  const DrinkCardWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed(Routes.DRINK_DETAILS, arguments: item),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Image.network(
                  item.image != null && item.image!.isNotEmpty
                      ? item.image!
                      : 'https://via.placeholder.com/300',
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Icon(Icons.local_drink, size: 50),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name ?? "Drink",
                    style: AppTextStyles.foodTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${item.price}\$",
                        style: AppTextStyles.price,
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.find<CartController>().addToCart(item);
                          Get.snackbar(
                            "Added",
                            "${item.name} added to cart",
                            snackPosition: SnackPosition.BOTTOM,
                            duration: const Duration(seconds: 1),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: AppColors.primaryOrange,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.add, color: Colors.white, size: 20),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
