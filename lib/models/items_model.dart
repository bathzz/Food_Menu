class Category {
  final String id;
  final String name;
  final String imagePath;

  Category({required this.id, required this.name, required this.imagePath});
}

var categories = [
  Category(id: 'food', name: 'Foods', imagePath: 'assets/images/528x525.png'),
  Category(
    id: 'drink',
    name: 'Drinks',
    imagePath:
        'assets/images/pngtree-the-ultimate-guide-to-homemade-fruit-juices-png-image_13014022.png',
  ),
  Category(
    id: 'snack',
    name: 'Snacks',
    imagePath:
        'assets/images/tasty-fast-food-combo-with-burger-fries-and-fried-chicken-png.png',
  ),
  Category(
    id: 'dessert',
    name: 'Dessert',
    imagePath:
        'assets/images/pngtree-bakery-shop-desserts-sweet-cakes-and-cookies-png-image_15121469.png',
  ),
];

class FoodItem {
  final String id;
  final String name;
  final String description;
  final String imagePath;
  final int price; // In KHR

  FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.imagePath,
    required this.price,
  });
}

var popularItems = [
  FoodItem(
    id: 'p1',
    name: 'Cambodian Fish\nAmok Recipe',
    description:
        'Our Cambodian fish amok recipe is traditional – an authentic steamed fish curry made to a classic recipe from an older generation of cooks who believe that if it’s not properly steamed, it’s not amok trei, a steamed fish curry. ‘Amok’ means to steam in banana leaves in Khmer and many Cambodians believe this refined dish is a Royal Khmer specialty dating back to the  Khmer Empire. Although the banana leaf packaging and firm-ish texture also made it easy for farmers to transport to the rice fields for lunch.',
    imagePath: 'assets/images/download.jpg',
    price: 15000,
  ),
  FoodItem(
    id: 'p2',
    name: 'Prahok with pork\nbelly',
    description:
        'Our Cambodian fish amok recipe is traditional – an authentic steamed fish curry made to a classic recipe from an older generation of cooks who believe that if it’s not properly steamed, it’s not amok trei, a steamed fish curry. ‘Amok’ means to steam in banana leaves in Khmer and many Cambodians believe this refined dish is a Royal Khmer specialty dating back to the  Khmer Empire. Although the banana leaf packaging and firm-ish texture also made it easy for farmers to transport to the rice fields for lunch.',
    imagePath: 'assets/images/2016_Phnom_Penh,_Amok_trey_(02).jpg',
    price: 12000,
  ),
  FoodItem(
    id: 'p1',
    name: 'Cambodian Fish\nAmok Recipe',
    description:
        'Our Cambodian fish amok recipe is traditional – an authentic steamed fish curry made to a classic recipe from an older generation of cooks who believe that if it’s not properly steamed, it’s not amok trei, a steamed fish curry. ‘Amok’ means to steam in banana leaves in Khmer and many Cambodians believe this refined dish is a Royal Khmer specialty dating back to the  Khmer Empire. Although the banana leaf packaging and firm-ish texture also made it easy for farmers to transport to the rice fields for lunch.',
    imagePath: 'assets/images/download.jpg',
    price: 15000,
  ),
  FoodItem(
    id: 'p2',
    name: 'Prahok with pork\nbelly',
    description:
        'Our Cambodian fish amok recipe is traditional – an authentic steamed fish curry made to a classic recipe from an older generation of cooks who believe that if it’s not properly steamed, it’s not amok trei, a steamed fish curry. ‘Amok’ means to steam in banana leaves in Khmer and many Cambodians believe this refined dish is a Royal Khmer specialty dating back to the  Khmer Empire. Although the banana leaf packaging and firm-ish texture also made it easy for farmers to transport to the rice fields for lunch.',
    imagePath: 'assets/images/2016_Phnom_Penh,_Amok_trey_(02).jpg',
    price: 12000,
  ),
];

var allFoods = [
  FoodItem(
    id: 'p1',
    name: 'Amok Recipe',
    description:
        'Our Cambodian fish amok recipe is traditional – an authentic steamed fish curry made to a classic recipe from an older generation of cooks who believe that if it’s not properly steamed, it’s not amok trei, a steamed fish curry. ‘Amok’ means to steam in banana leaves in Khmer and many Cambodians believe this refined dish is a Royal Khmer specialty dating back to the  Khmer Empire. Although the banana leaf packaging and firm-ish texture also made it easy for farmers to transport to the rice fields for lunch.',
    imagePath: 'assets/images/pop_fish.png',
    price: 15000,
  ),
  FoodItem(
    id: 'p2',
    name: 'Prahok with pork',
    description:
        'Our Cambodian fish amok recipe is traditional – an authentic steamed fish curry made to a classic recipe from an older generation of cooks who believe that if it’s not properly steamed, it’s not amok trei, a steamed fish curry. ‘Amok’ means to steam in banana leaves in Khmer and many Cambodians believe this refined dish is a Royal Khmer specialty dating back to the  Khmer Empire. Although the banana leaf packaging and firm-ish texture also made it easy for farmers to transport to the rice fields for lunch.',
    imagePath: 'assets/images/pop_prahok.png',
    price: 12000,
  ),
  FoodItem(
    id: 'p1',
    name: 'Amok Recipe',
    description:
        'Our Cambodian fish amok recipe is traditional – an authentic steamed fish curry made to a classic recipe from an older generation of cooks who believe that if it’s not properly steamed, it’s not amok trei, a steamed fish curry. ‘Amok’ means to steam in banana leaves in Khmer and many Cambodians believe this refined dish is a Royal Khmer specialty dating back to the  Khmer Empire. Although the banana leaf packaging and firm-ish texture also made it easy for farmers to transport to the rice fields for lunch.',
    imagePath: 'assets/images/download.jpg',
    price: 15000,
  ),
  FoodItem(
    id: 'p2',
    name: 'Prahok with pork',
    description:
        'Our Cambodian fish amok recipe is traditional – an authentic steamed fish curry made to a classic recipe from an older generation of cooks who believe that if it’s not properly steamed, it’s not amok trei, a steamed fish curry. ‘Amok’ means to steam in banana leaves in Khmer and many Cambodians believe this refined dish is a Royal Khmer specialty dating back to the  Khmer Empire. Although the banana leaf packaging and firm-ish texture also made it easy for farmers to transport to the rice fields for lunch.',
    imagePath: 'assets/images/2016_Phnom_Penh,_Amok_trey_(02).jpg',
    price: 12000,
  ),
];

class DrinkItem {
  final int? id;
  final String name;
  final String description;
  final double price;
  final String imagePath;

  DrinkItem({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imagePath,
  });
}

var drinks = [
  DrinkItem(
    id: 7,
    name: "Sting",
    description: "333ml, Price",
    price: 1.99,
    imagePath:
        "assets/images/icon-512-512-true-e98b059bec2fb18deba01786c9b184c4.png",
  ),

  DrinkItem(
    id: 11,
    name: "Pepsi Can",
    description: "330ml, Price",
    price: 4.99,
    imagePath: "assets/images/40113907_5-sting-energy-drink.webp",
  ),
  DrinkItem(
    id: 10,
    name: "Coca Cola Can",
    description: "325ml, Price",
    price: 4.99,
    imagePath: "assets/images/coca-cola-original.png",
  ),
  DrinkItem(
    id: 7,
    name: "Sting",
    description: "333ml, Price",
    price: 1.99,
    imagePath:
        "assets/images/icon-512-512-true-e98b059bec2fb18deba01786c9b184c4.png",
  ),

  DrinkItem(
    id: 11,
    name: "Pepsi Can",
    description: "330ml, Price",
    price: 4.99,
    imagePath: "assets/images/40113907_5-sting-energy-drink.webp",
  ),
  DrinkItem(
    id: 10,
    name: "Coca Cola Can",
    description: "325ml, Price",
    price: 4.99,
    imagePath: "assets/images/coca-cola-original.png",
  ),
    DrinkItem(
    id: 10,
    name: "Coca Cola Can",
    description: "325ml, Price",
    price: 4.99,
    imagePath: "assets/images/coca-cola-original.png",
  ),
  DrinkItem(
    id: 7,
    name: "Sting",
    description: "333ml, Price",
    price: 1.99,
    imagePath:
        "assets/images/icon-512-512-true-e98b059bec2fb18deba01786c9b184c4.png",
  ),

  DrinkItem(
    id: 11,
    name: "Pepsi Can",
    description: "330ml, Price",
    price: 4.99,
    imagePath: "assets/images/40113907_5-sting-energy-drink.webp",
  ),
  DrinkItem(
    id: 10,
    name: "Coca Cola Can",
    description: "325ml, Price",
    price: 4.99,
    imagePath: "assets/images/coca-cola-original.png",
  ),
];
