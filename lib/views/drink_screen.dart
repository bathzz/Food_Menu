import 'package:flutter/material.dart';
import 'package:food_menu_app/models/food_model.dart';

import 'package:food_menu_app/services/api_service.dart';
import 'package:food_menu_app/widgets/drink_card_widget.dart';


class DrinkScreen extends StatefulWidget {
  const DrinkScreen({super.key});

  @override
  State<DrinkScreen> createState() => _DrinkScreenState();
}

class _DrinkScreenState extends State<DrinkScreen> {
  late Future<List<Food>> futureDrinks;
  initState() {
    super.initState();
    futureDrinks = getDrinks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 249, 249, 249),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        title: Text(
          "Drinks",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        shape: Border(
          bottom: BorderSide(
            width: 1,
            color: const Color.fromARGB(255, 227, 227, 227),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
          child: FutureBuilder<List<Food>>(
                    future: futureDrinks,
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
        
                      final drinks = snapshot.data!;
        
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        // itemCount: foods.length,
                        itemCount: drinks.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.75,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                            ),
                        itemBuilder: (context, index) {
                          return DrinkCardWidget(item: drinks[index] );
                        },
                      );
                    },
                  ),
        ),
      ),
    );
  }
}
