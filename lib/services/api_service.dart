import 'package:food_menu_app/app/data/models/food_model.dart';
import 'package:food_menu_app/app/data/services/api_service.dart' as app_api;

// Backwards-compatible wrappers for the older screens in lib/views.
Future<List<Food>> getPopularFoods() => app_api.ApiService.getPopularFoods();

Future<List<Food>> getAllMenu() => app_api.ApiService.getAllMenu();

Future<List<Food>> getFoods() => app_api.ApiService.getFoods();

Future<List<Food>> getDrinks() => app_api.ApiService.getDrinks();

Future<List<Food>> getSnacks() => app_api.ApiService.getSnacks();

Future<List<Food>> getDesserts() => app_api.ApiService.getDesserts();
