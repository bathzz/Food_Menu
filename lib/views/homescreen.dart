import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:food_menu_app/constants.dart';
import 'package:food_menu_app/models/food_model.dart';
import 'package:food_menu_app/models/items_model.dart';
import 'package:food_menu_app/models/items_model.dart' as MockData;
import 'package:food_menu_app/services/api_service.dart';
import 'package:food_menu_app/views/card_screen.dart';
import 'package:food_menu_app/views/search_screen.dart';
import 'package:food_menu_app/widgets/cart_badge.dart';
import 'package:food_menu_app/widgets/categories_widget.dart';
import 'package:food_menu_app/widgets/popluar_widget.dart';
import 'package:food_menu_app/widgets/product_card_widget.dart';
import 'package:food_menu_app/widgets/search_widget.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List<String> bannerImg = [
    "https://dynamic-media-cdn.tripadvisor.com/media/photo-o/17/ca/5d/27/wwwchangkrankhmercom.jpg?w=900&h=500&s=1",
    "https://www.amazon-angkor.com/userfiles/mobile/amazon-angkor-restaurant-mobile.jpg",
    "https://dynamic-media-cdn.tripadvisor.com/media/photo-o/29/bc/21/19/damnak-mahob-khmer-restaurant.jpg?w=900&h=500&s=1",
  ];
  int _currentIndex = 0;
  late Future<List<Food>> futurePopularFoods;
  late Future<List<Food>> futureAllFoods;
  @override
  void initState() {
    super.initState();
    futurePopularFoods = getPopularFoods(); // ✅ CALL ONCE
    futureAllFoods = getAllMenu();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      // backgroundColor: const Color.fromARGB(255, 255, 251, 247),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 50),
                Row(
                  children: [
                    Expanded(
                      child: SearchWidget(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SearchScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      height: 52,
                      width: 52,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 255, 253, 253),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CardScreen(),
                            ),
                          );
                        },
                        icon: const CartBadge(
                          child: Icon(Icons.shopping_bag_outlined),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                CarouselSlider(
                  options: CarouselOptions(
                    height: 150,

                    autoPlay: true,
                    autoPlayInterval: const Duration(seconds: 3),
                    autoPlayAnimationDuration: const Duration(
                      milliseconds: 800,
                    ),
                    enlargeCenterPage: true,
                    // viewportFraction: 1,
                    onPageChanged: (index, reason) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                  ),
                  items: bannerImg.map((path) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.network(path, fit: BoxFit.cover),

                            // Gradient overlay
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [
                                    Colors.black.withOpacity(0.35),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                            ),

                            // Optional text
                            const Positioned(
                              left: 16,
                              bottom: 16,
                              child: Text(
                                "Khmer Angkor\nRestaurant",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: bannerImg.asMap().entries.map((entry) {
                    return Container(
                      width: _currentIndex == entry.key ? 16 : 8,
                      height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: _currentIndex == entry.key
                            ? Colors.green
                            : Colors.grey.shade300,
                      ),
                    );
                  }).toList(),
                ),
                SizedBox(height: 10),
                Text(
                  "Category",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: categories
                        .map((cat) => CategoryItem(category: cat))
                        .toList(),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Popular',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text('See all', style: AppTextStyles.seeAll),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 135,
                  child: FutureBuilder<List<Food>>(
                    future: futurePopularFoods, // ✅ USE VARIABLE
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (snapshot.hasError) {
                        return const Center(
                          child: Text("Error: Failed to load food list"),
                        );
                      }

                      final foods = snapshot.data!;

                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: foods.length,
                        itemBuilder: (context, index) {
                          return PopularItemCard(item: foods[index]);
                        },
                      );
                    },
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'All Menu',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text('See all', style: AppTextStyles.seeAll),
                  ],
                ),
                SizedBox(height: 16),
                FutureBuilder<List<Food>>(
                  future: futureAllFoods,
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

                    final foods = snapshot.data!;

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      // itemCount: foods.length,
                      itemCount: 16,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.75,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                          ),
                      itemBuilder: (context, index) {
                        return ProductCard(item: foods[index]);
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
