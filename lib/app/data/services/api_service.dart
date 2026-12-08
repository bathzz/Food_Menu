import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:food_menu_app/app/data/models/food_model.dart';

class ApiService {
  // Override when running on a physical device, for example:
  // flutter run --dart-define=API_BASE_URL=http://192.168.1.10:8001/api
  static const String _configuredBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
  );

  static String get baseUrl {
    if (_configuredBaseUrl.isNotEmpty) return _configuredBaseUrl;

    if (kIsWeb) return 'http://127.0.0.1:8001/api';
    if (defaultTargetPlatform == TargetPlatform.android) {
      // 10.0.2.2 points from the Android emulator to the host computer.
      return 'http://10.0.2.2:8001/api';
    }

    // iOS Simulator, macOS, Windows and Linux can use the host loopback.
    return 'http://127.0.0.1:8001/api';
  }

  static Future<List<Food>> getPopularFoods() async {
    return _getFoods('/popularfoods');
  }

  static Future<List<Food>> getAllMenu() async {
    return _getFoods('/_all_foods');
  }

  static Future<List<Food>> getFoods() async {
    return _getFoods('/foods');
  }

  static Future<List<Food>> getDrinks() async {
    return _getFoods('/drinks');
  }

  static Future<List<Food>> getSnacks() async {
    return _getFoods('/snacks');
  }

  static Future<List<Food>> getDesserts() async {
    return _getFoods('/desserts');
  }

  static Future<List<Food>> _getFoods(String path) async {
    final uri = Uri.parse('$baseUrl$path');
    final response = await http
        .get(
          uri,
          headers: const {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
          },
        )
        .timeout(const Duration(seconds: 15));

    final body = response.body.trim();
    if (body.startsWith('<')) {
      throw Exception(
        'Laravel returned HTML instead of JSON '
        '(HTTP ${response.statusCode}). Check the Laravel server log.',
      );
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('GET $path failed (${response.statusCode}): $body');
    }

    final decoded = json.decode(body);
    final rawItems = decoded is List
        ? decoded
        : decoded is Map<String, dynamic> && decoded['data'] is List
        ? decoded['data'] as List
        : null;

    if (rawItems == null) {
      throw const FormatException('The API response is not a food list');
    }

    return rawItems
        .map((item) => Food.fromJson(Map<String, dynamic>.from(item as Map)))
        .toList();
  }
}
