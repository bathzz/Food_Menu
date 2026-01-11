import 'package:flutter/material.dart';
import 'package:food_menu_app/constants.dart';
import 'package:food_menu_app/models/food_model.dart';
import 'package:food_menu_app/services/api_service.dart';
import 'package:food_menu_app/widgets/product_card_widget.dart';

class SnackScreen extends StatefulWidget {
  const SnackScreen({super.key});

  @override
  State<SnackScreen> createState() => _SnackScreenState();
}

class _SnackScreenState extends State<SnackScreen> {
  late Future<List<Food>> futureSnacks;
  @override
  void initState() {
    super.initState();
    futureSnacks = getSnacks();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.background,
        title: Text(
          "Snacks",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        shape: Border(
          bottom: BorderSide(
            width: 1,
            color: const Color.fromARGB(255, 224, 224, 224),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
          child: FutureBuilder<List<Food>>(
                      future: futureSnacks,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(20),
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
          
                        if (snapshot.hasError) {
                          return const Center(
                            child: Text("Error: Failed to load menu"),
                          );
                        }
          
                        final snacks = snapshot.data!;
          
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                      
                          itemCount: snacks.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.75,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                              ),
                          itemBuilder: (context, index) {
                            return ProductCard(item: snacks[index]);
                          },
                        );
                      },
                    ),
        ),
      ),
    );
  }
}
