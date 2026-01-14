import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:food_menu_app/app/data/models/food_model.dart';

class ApiService {
  static const String baseUrl = "http://10.0.2.2:8000/api";

  static Future<List<Food>> getPopularFoods() async {
    final response = await http.get(Uri.parse("$baseUrl/popularfoods"));
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((json) => Food.fromJson(json)).toList();
    }
    return [];
  }

  static Future<List<Food>> getAllMenu() async {
    final response = await http.get(Uri.parse("$baseUrl/_all_foods"));
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((json) => Food.fromJson(json)).toList();
    }
    return [];
  }

  static Future<List<Food>> getFoods() async {
    final response = await http.get(Uri.parse("$baseUrl/foods"));
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((json) => Food.fromJson(json)).toList();
    }
    return [];
  }

  static Future<List<Food>> getDrinks() async {
    final response = await http.get(Uri.parse("$baseUrl/drinks"));
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((json) => Food.fromJson(json)).toList();
    }
    return [];
  }

  static Future<List<Food>> getSnacks() async {
    final response = await http.get(Uri.parse("$baseUrl/snacks"));
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((json) => Food.fromJson(json)).toList();
    }
    return [];
  }

  static Future<List<Food>> getDesserts() async {
    final response = await http.get(Uri.parse("$baseUrl/desserts"));
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((json) => Food.fromJson(json)).toList();
    }
    return [];
  }
}
